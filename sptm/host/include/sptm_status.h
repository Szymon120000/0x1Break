#ifndef SPTM_STATUS_H
#define SPTM_STATUS_H

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Status codes shared by the host-side static-semantics model.
 * No code in this project performs live kernel access.
 */
typedef enum sptm_status {
    SPTM_OK = 0,
    SPTM_ERR_INVALID = -1,
    SPTM_ERR_FILL_UNSET = -2,
    SPTM_ERR_FILL_INVALID = -3,
    SPTM_ERR_SYNTHETIC_DISALLOWED = -4,
    SPTM_ERR_RANGE = -5,
    SPTM_ERR_ALIGN = -6,
    SPTM_ERR_IO = -7,
    SPTM_ERR_UNSUPPORTED = -8,
    SPTM_ERR_NOT_IMPLEMENTED = -9,
    SPTM_ERR_LOCK_BUSY = -10,
    SPTM_ERR_LOCK_MISMATCH = -11,
    SPTM_ERR_PANIC = -12,
    SPTM_ERR_VIOLATION = -13,
    SPTM_ERR_OVERFLOW = -14,
    SPTM_ERR_REENTRANT = -15,
    SPTM_ERR_COUNTER_ZERO = -16
} sptm_status;

const char *sptm_status_str(sptm_status status);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_STATUS_H */
