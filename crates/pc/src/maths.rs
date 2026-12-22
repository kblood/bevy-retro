//! Sine, powers and logarithms differ in the last bit from one C library to the next, and so does a game after some hundred steps. Programs for the
//! Amiga have these functions from Rust's compiler_builtins, which is the code of the crate `libm`; here they take the place of the PC's own, so
//! that results can be compared. (On DOS the FPU does some of them, so there a long run may differ.) From the crate `same-maths` of rust-amiga.

macro_rules! functions {
    ($t:ty: $($name:ident($($a:ident),*))*) => {$(
        #[unsafe(no_mangle)]
        extern "C" fn $name($($a: $t),*) -> $t { libm::$name($($a),*) }
    )*};
}

functions! { f32:
    sinf(x) cosf(x) tanf(x) asinf(x) acosf(x) atanf(x) atan2f(y, x) sinhf(x) coshf(x) tanhf(x)
    expf(x) exp2f(x) expm1f(x) logf(x) log2f(x) log10f(x) log1pf(x) powf(x, y) cbrtf(x) hypotf(x, y)
}
functions! { f64:
    sin(x) cos(x) tan(x) asin(x) acos(x) atan(x) atan2(y, x) sinh(x) cosh(x) tanh(x)
    exp(x) exp2(x) expm1(x) log(x) log2(x) log10(x) log1p(x) pow(x, y) cbrt(x) hypot(x, y)
}
