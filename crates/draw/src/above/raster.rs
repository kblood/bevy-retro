use super::{PAINT_FIRST, PAINTS, Point};

pub const WIDTH: usize = 320;
pub const HEIGHT: usize = 200;

#[derive(Clone, Copy)]
pub(super) struct Rect {
    pub left: i32,
    pub top: i32,
    pub right: i32,
    pub bottom: i32,
}

impl Rect {
    pub fn new(at: Point, width: i32, height: i32) -> Self {
        Self {
            left: at.x,
            top: at.y,
            right: at.x + width,
            bottom: at.y + height,
        }
    }

    pub fn offset(self, by: Point) -> Self {
        Self {
            left: self.left + by.x,
            top: self.top + by.y,
            right: self.right + by.x,
            bottom: self.bottom + by.y,
        }
    }

    pub fn swept(self, by: Point) -> Self {
        Self {
            left: self.left + by.x.min(0),
            top: self.top + by.y.min(0),
            right: self.right + by.x.max(0),
            bottom: self.bottom + by.y.max(0),
        }
    }

    pub fn center(self) -> Point {
        Point::new(self.left + (self.right - self.left) / 2, self.top + (self.bottom - self.top) / 2)
    }

    pub fn visible(self) -> bool {
        self.left < WIDTH as i32 && self.right > 0 && self.top < HEIGHT as i32 && self.bottom > 0
    }

    fn clip(self) -> Self {
        Self {
            left: self.left.max(0),
            top: self.top.max(0),
            right: self.right.min(WIDTH as i32),
            bottom: self.bottom.min(HEIGHT as i32),
        }
    }
}

pub(super) struct Screen<'a>(pub &'a mut [u8]);

impl Screen<'_> {
    pub fn tile(&mut self, at: Point, side: i32, tile: &[u8]) {
        let rect = Rect::new(at, side, side).clip();
        if rect.left >= rect.right || rect.top >= rect.bottom {
            return;
        }
        let wide = (rect.right - rect.left) as usize;
        let mut from = ((rect.top - at.y) * side + rect.left - at.x) as usize;
        let mut to = rect.top as usize * WIDTH + rect.left as usize;
        for _ in rect.top..rect.bottom {
            self.0[to..to + wide].copy_from_slice(&tile[from..from + wide]);
            from += side as usize;
            to += WIDTH;
        }
    }

    pub fn sprite(&mut self, bounds: Rect, frame: &[u8], paint: u8) {
        let rect = bounds.clip();
        let side = bounds.right - bounds.left;
        let wide = (rect.right - rect.left) as usize;
        let mut from = ((rect.top - bounds.top) * side + rect.left - bounds.left) as usize;
        let mut to = rect.top as usize * WIDTH + rect.left as usize;
        let paint_shift = (paint % PAINTS) * 4;
        for _ in rect.top..rect.bottom {
            for (dst, &src) in self.0[to..to + wide].iter_mut().zip(&frame[from..from + wide]) {
                if src != 0 {
                    *dst = if (PAINT_FIRST..PAINT_FIRST + 4).contains(&src) {
                        src + paint_shift
                    } else {
                        src
                    };
                }
            }
            from += side as usize;
            to += WIDTH;
        }
    }

    /// Trace parallel spans across a wall parallelogram. For east/west walls the axes
    /// are swapped, but texture coordinates stay in facade space.
    pub fn wall(&mut self, along: i32, across: i32, length: i32, shear: i32, depth: i32, side: i32, tile: &[u8], transpose: bool) {
        let (limit, cross_limit, stride, cross_stride) = if transpose {
            (HEIGHT, WIDTH, WIDTH, 1)
        } else {
            (WIDTH, HEIGHT, 1, WIDTH)
        };
        let first = across.min(across + depth).max(0);
        let last = across.max(across + depth).min(cross_limit as i32);
        for line in first..last {
            let step = (line - across).abs();
            let start = along + shear * step / depth.abs();
            let left = start.max(0);
            let right = (start + length).min(limit as i32);
            if left >= right {
                continue;
            }
            let row = (side - 1 - step * (side - 1) / depth.abs()) as usize * side as usize;
            let mut column = ((left - start) % side) as usize;
            let mut dst = line as usize * cross_stride + left as usize * stride;
            for _ in left..right {
                self.0[dst] = tile[row + column];
                dst += stride;
                column += 1;
                if column == side as usize {
                    column = 0;
                }
            }
        }
    }
}
