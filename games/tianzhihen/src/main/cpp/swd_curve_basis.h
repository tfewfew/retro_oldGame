#pragma once

#include <string.h>

static inline float swd_curve_dot(const float* left, const float* right, unsigned stride) {
    // Preserve the original operation order and separate multiply/add rounding.
    float result = left[1] * right[stride];
    result += left[0] * right[0];
    result += left[2] * right[2 * stride];
    return result + left[3] * right[3 * stride];
}

static inline void swd_curve_multiply_row(void* output, const void* input, const float basis[16]) {
    float vector[4];
    float result[4];
    memcpy(vector, input, sizeof(vector));
    for (unsigned column = 0; column < 4; ++column) {
        result[column] = swd_curve_dot(vector, basis + column, 4);
    }
    memcpy(output, result, sizeof(result));
}

static inline void swd_curve_multiply_column(void* output, const float basis[16], const void* input) {
    float vector[4];
    float result[4];
    memcpy(vector, input, sizeof(vector));
    for (unsigned row = 0; row < 4; ++row) {
        result[row] = swd_curve_dot(basis + 4 * row, vector, 1);
    }
    memcpy(output, result, sizeof(result));
}

static inline void swd_curve_weights(void* output, const float basis[16], float t) {
    float square = t * t;
    const float powers[4] = {square * t, square, t, 1.0f};
    swd_curve_multiply_row(output, powers, basis);
}

static inline void swd_curve_transpose(void* output, const float basis[16]) {
    float matrix[16];
    for (unsigned row = 0; row < 4; ++row) {
        for (unsigned column = 0; column < 4; ++column) {
            matrix[4 * row + column] = basis[4 * column + row];
        }
    }
    memcpy(output, matrix, sizeof(matrix));
}
