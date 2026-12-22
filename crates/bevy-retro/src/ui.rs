//! Texts and boxes over the picture, by the names they have in `bevy_ui`: enough for a score, a title and a menu.
//!
//! Lengths are those of the window the game asked for. If it asked for 1280 x 720 and got 320 x 200, everything is a quarter as large.
//! Boxes stand in a row or a column, or at a distance from the edges of the box they are in. There is one font, in whole multiples of its size.
use bevy::{color::ColorToPacked, prelude::*};
use retro_draw::{gl::Gl, panel::{Area, Ink, Panel}};

#[derive(Clone, Copy, Debug, Default, PartialEq, Reflect)]
pub enum Val {
    #[default]
    Auto,
    Px(f32),
    /// Of the box around it.
    Percent(f32),
    /// Hundredths of the window's width.
    Vw(f32),
    Vh(f32),
}
/// Whole numbers and others.
pub trait Number {
    fn number(self) -> f32;
}
macro_rules! numbers { ($($t:ty)*) => { $(impl Number for $t { fn number(self) -> f32 { self as f32 } })* }; }
numbers!(f32 i32 u32 u8 usize);
pub fn px(v: impl Number) -> Val {
    Val::Px(v.number())
}
pub fn percent(v: impl Number) -> Val {
    Val::Percent(v.number())
}
pub fn vw(v: impl Number) -> Val {
    Val::Vw(v.number())
}
pub fn vh(v: impl Number) -> Val {
    Val::Vh(v.number())
}
pub fn auto() -> Val {
    Val::Auto
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Reflect)]
pub enum PositionType {
    #[default]
    Relative,
    Absolute,
}
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Reflect)]
pub enum Display {
    #[default]
    Flex,
    None,
}
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Reflect)]
pub enum FlexDirection {
    #[default]
    Row,
    Column,
}
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Reflect)]
pub enum AlignItems {
    #[default]
    Default,
    Start,
    FlexStart,
    Center,
    End,
    FlexEnd,
    Stretch,
}
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Reflect)]
pub enum JustifyContent {
    #[default]
    Default,
    Start,
    FlexStart,
    Center,
    End,
    FlexEnd,
    SpaceBetween,
}
#[derive(Clone, Copy, Debug, Default, PartialEq, Reflect)]
pub struct UiRect {
    pub left: Val,
    pub right: Val,
    pub top: Val,
    pub bottom: Val,
}
impl UiRect {
    pub const fn all(v: Val) -> UiRect {
        UiRect { left: v, right: v, top: v, bottom: v }
    }
    pub const fn axes(x: Val, y: Val) -> UiRect {
        UiRect { left: x, right: x, top: y, bottom: y }
    }
}

#[derive(Component, Clone, Debug, Default, PartialEq, Reflect)]
#[reflect(Component, Default)]
#[require(Visibility, Transform)]
pub struct Node {
    pub display: Display,
    pub position_type: PositionType,
    pub left: Val,
    pub right: Val,
    pub top: Val,
    pub bottom: Val,
    pub width: Val,
    pub height: Val,
    pub flex_direction: FlexDirection,
    pub align_items: AlignItems,
    pub justify_content: JustifyContent,
    pub margin: UiRect,
    pub padding: UiRect,
    pub row_gap: Val,
    pub column_gap: Val,
}
#[derive(Component, Clone, Debug, Default, PartialEq, Reflect, Deref, DerefMut)]
#[reflect(Component, Default)]
#[require(Node, TextFont, TextColor)]
pub struct Text(pub String);
impl Text {
    pub fn new(text: impl Into<String>) -> Text {
        Text(text.into())
    }
}
impl From<&str> for Text {
    fn from(text: &str) -> Text {
        Text(text.into())
    }
}
#[derive(Clone, Copy, Debug, PartialEq, Reflect)]
pub enum FontSize {
    Px(f32),
}
impl From<f32> for FontSize {
    fn from(v: f32) -> FontSize {
        FontSize::Px(v)
    }
}
#[derive(Component, Clone, Debug, PartialEq, Reflect)]
#[reflect(Component, Default)]
pub struct TextFont {
    pub font_size: FontSize,
}
impl Default for TextFont {
    fn default() -> Self {
        TextFont { font_size: FontSize::Px(20.0) }
    }
}
#[derive(Component, Clone, Copy, Debug, PartialEq, Reflect)]
#[reflect(Component, Default)]
pub struct TextColor(pub Color);
impl Default for TextColor {
    fn default() -> Self {
        TextColor(Color::WHITE)
    }
}
#[derive(Component, Clone, Copy, Debug, Default, PartialEq, Reflect)]
#[reflect(Component, Default)]
#[require(Node)]
pub struct BackgroundColor(pub Color);

pub(crate) type Boxes<'w, 's> = Query<
    'w,
    's,
    (
        Entity,
        &'static Node,
        Option<&'static Text>,
        Option<&'static TextFont>,
        Option<&'static TextColor>,
        Option<&'static BackgroundColor>,
        Option<&'static Children>,
        Option<&'static ChildOf>,
        &'static InheritedVisibility,
    ),
>;

/// Anything that could make the texts and boxes look different, except one that is gone.
pub(crate) type NewBox = Or<(
    Changed<Node>,
    Changed<Text>,
    Changed<TextFont>,
    Changed<TextColor>,
    Changed<BackgroundColor>,
    Changed<Children>,
    Changed<ChildOf>,
    Changed<InheritedVisibility>,
)>;

/// Something on the panel.
#[derive(Clone, PartialEq, Debug)]
enum Item {
    Box(Area, Ink),
    Text { at: (i32, i32), text: String, scale: i32, ink: Ink },
}
impl Item {
    fn area(&self) -> Area {
        match self {
            Item::Box(a, _) => *a,
            Item::Text { at, text, scale, .. } => Area::new(at.0, at.1, Panel::measure(text, *scale) + scale, 9 * scale),
        }
    }
}

/// Lays everything out and paints what has changed.
#[derive(Default)]
pub(crate) struct Ui {
    items: Vec<Item>,
    /// Dots for each unit of the window when it was last laid out.
    dot: f32,
}

struct Lay<'a, 'w, 's> {
    boxes: &'a Boxes<'w, 's>,
    window: Vec2,
    /// Dots for each unit of the game's window.
    dot: f32,
    items: Vec<Item>,
}
fn ink(c: Color) -> Ink {
    Srgba::from(c).to_u8_array()
}

impl Lay<'_, '_, '_> {
    /// In dots.
    fn length(&self, v: Val, around: f32) -> Option<f32> {
        match v {
            Val::Auto => None,
            Val::Px(v) => Some(v * self.dot),
            Val::Percent(v) => Some(v * around / 100.0),
            Val::Vw(v) => Some(v * self.window.x / 100.0),
            Val::Vh(v) => Some(v * self.window.y / 100.0),
        }
    }
    /// Left and top, and both together with right and bottom.
    fn edges(&self, r: &UiRect, around: Vec2) -> (Vec2, Vec2) {
        let l = |v: Val| self.length(v, around.x).unwrap_or(0.0);
        let first = Vec2::new(l(r.left), l(r.top));
        (first, first + Vec2::new(l(r.right), l(r.bottom)))
    }
    fn scale(&self, font: Option<&TextFont>) -> i32 {
        let FontSize::Px(size) = font.map_or(FontSize::Px(20.0), |f| f.font_size);
        // A letter with its tail is nine dots high.
        ((size * self.dot / 9.0 + 0.5) as i32).max(1)
    }
    fn gap(&self, node: &Node, around: Vec2) -> f32 {
        let gap = if node.flex_direction == FlexDirection::Row { node.column_gap } else { node.row_gap };
        self.length(gap, around.x).unwrap_or(0.0)
    }

    fn size(&self, id: Entity, around: Vec2) -> Vec2 {
        let Ok((_, node, text, font, _, _, children, _, _)) = self.boxes.get(id) else { return Vec2::ZERO };
        let own = Vec2::new(self.length(node.width, around.x).unwrap_or(-1.0), self.length(node.height, around.y).unwrap_or(-1.0));
        if own.min_element() >= 0.0 {
            return own;
        }
        let padding = self.edges(&node.padding, around).1;
        let mut content = Vec2::ZERO;
        if let Some(text) = text {
            let scale = self.scale(font);
            let wide = text.lines().map(|l| Panel::measure(l, scale)).max().unwrap_or(0);
            content = Vec2::new(wide as f32, (text.lines().count() as i32 * 10 * scale - scale).max(0) as f32);
        }
        let room = own.max(Vec2::ZERO);
        let mut count = 0;
        for child in children.iter().flat_map(|c| c.iter()) {
            let Ok(n) = self.boxes.get(child).map(|c| c.1) else { continue };
            if n.position_type == PositionType::Absolute || n.display == Display::None {
                continue;
            }
            let s = self.size(child, room) + self.edges(&n.margin, room).1;
            if node.flex_direction == FlexDirection::Row {
                content = Vec2::new(content.x + s.x, content.y.max(s.y));
            } else {
                content = Vec2::new(content.x.max(s.x), content.y + s.y);
            }
            count += 1;
        }
        let gaps = self.gap(node, around) * (count - 1).max(0) as f32;
        content += if node.flex_direction == FlexDirection::Row { Vec2::new(gaps, 0.0) } else { Vec2::new(0.0, gaps) };
        content += padding;
        Vec2::new(if own.x < 0.0 { content.x } else { own.x }, if own.y < 0.0 { content.y } else { own.y })
    }

    fn place(&mut self, id: Entity, at: Vec2, size: Vec2) {
        let boxes = self.boxes;
        let Ok((_, node, text, font, colour, back, children, _, visible)) = boxes.get(id) else { return };
        if node.display == Display::None || !visible.get() {
            return;
        }
        let whole = |v: Vec2| ((v.x + 0.5) as i32, (v.y + 0.5) as i32);
        let ((x, y), (w, h)) = (whole(at), whole(size));
        if let Some(b) = back.filter(|b| b.0.alpha() > 0.0) {
            self.items.push(Item::Box(Area::new(x, y, w, h), ink(b.0)));
        }
        let (first, both) = self.edges(&node.padding, size);
        let (start, room) = (at + first, (size - both).max(Vec2::ZERO));
        if let Some(text) = text {
            let scale = self.scale(font);
            let ink = ink(colour.map_or(Color::WHITE, |c| c.0));
            let (x, y) = whole(start);
            for (i, line) in text.lines().enumerate().filter(|(_, l)| !l.is_empty()) {
                self.items.push(Item::Text { at: (x, y + i as i32 * 10 * scale), text: line.into(), scale, ink });
            }
        }
        let Some(children) = children else { return };
        let row = node.flex_direction == FlexDirection::Row;
        // Along the row or column first, then across it.
        let along = |v: Vec2| if row { v } else { v.yx() };
        let mut flow = Vec::new();
        for child in children.iter() {
            let Ok(n) = boxes.get(child).map(|c| c.1) else { continue };
            let own = self.size(child, room);
            if n.position_type == PositionType::Absolute {
                self.free(child, n, at, size);
            } else if n.display != Display::None {
                flow.push((child, own, self.edges(&n.margin, room)));
            }
        }
        let gap = self.gap(node, size);
        let used: f32 = flow.iter().map(|(_, s, m)| along(*s + m.1).x).sum::<f32>() + gap * (flow.len() as f32 - 1.0).max(0.0);
        let left = along(room).x - used;
        let (mut pen, between) = match node.justify_content {
            JustifyContent::Center => (left / 2.0, 0.0),
            JustifyContent::End | JustifyContent::FlexEnd => (left, 0.0),
            JustifyContent::SpaceBetween if flow.len() > 1 => (0.0, left / (flow.len() - 1) as f32),
            _ => (0.0, 0.0),
        };
        for (child, own, (before, margins)) in flow {
            let spare = along(room).y - along(own + margins).y;
            let across = match node.align_items {
                AlignItems::Center => spare / 2.0,
                AlignItems::End | AlignItems::FlexEnd => spare,
                _ => 0.0,
            };
            self.place(child, start + along(Vec2::new(pen, across)) + before, own);
            pen += along(own + margins).x + gap + between;
        }
    }

    /// At its distances from the edges of the box it is in.
    fn free(&mut self, id: Entity, node: &Node, at: Vec2, room: Vec2) {
        let mut size = self.size(id, room);
        let one = |low: Val, high: Val, room: f32, size: &mut f32, own: Val| match (self.length(low, room), self.length(high, room)) {
            (Some(l), Some(h)) if own == Val::Auto => {
                *size = (room - l - h).max(0.0);
                l
            }
            (Some(l), _) => l,
            (None, Some(h)) => room - h - *size,
            _ => 0.0,
        };
        let x = one(node.left, node.right, room.x, &mut size.x, node.width);
        let y = one(node.top, node.bottom, room.y, &mut size.y, node.height);
        let margin = self.edges(&node.margin, room).0;
        self.place(id, at + Vec2::new(x, y) + margin, size);
    }
}

impl Ui {
    pub fn fits(&self, dot: f32) -> bool {
        self.dot == dot
    }
    pub fn paint(&mut self, panel: &mut Panel, boxes: &Boxes, dot: f32) {
        self.dot = dot;
        let window = Vec2::new(panel.width as f32, panel.height as f32);
        let mut lay = Lay { boxes, window, dot, items: Vec::new() };
        let mut roots: Vec<Entity> = boxes.iter().filter(|b| b.7.is_none_or(|p| !boxes.contains(p.parent()))).map(|b| b.0).collect();
        roots.sort_unstable();
        for id in roots {
            if let Ok(node) = boxes.get(id).map(|b| b.1) {
                lay.free(id, node, Vec2::ZERO, window);
            }
        }
        let items = lay.items;
        if items == self.items {
            return;
        }
        // Where anything went, came or changed, all is painted anew.
        let gone = self.items.iter().filter(|i| !items.contains(i));
        let new = items.iter().filter(|i| !self.items.contains(i));
        let stale: Vec<Area> = gone.chain(new).map(Item::area).collect();
        for area in stale {
            let area = area.cut(panel.whole());
            panel.wipe(area);
            for item in &items {
                match item {
                    Item::Box(a, ink) => panel.rect(a.cut(area), *ink),
                    Item::Text { at, text, scale, ink } => panel.text(at.0, at.1, text, *scale, *ink, 0, area),
                }
            }
        }
        self.items = items;
    }
}

pub(crate) fn lay(gl: &mut dyn Gl, panel: &mut Panel) {
    panel.tiles(|id, x, y, pixels| gl.flat(id, x, y, pixels));
}
