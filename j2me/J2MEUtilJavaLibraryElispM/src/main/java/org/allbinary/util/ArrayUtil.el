;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.util

(defclass ArrayUtil (JObject)
  ((f_mathUtil :initform nil)))

(defvar ArrayUtil.jcell_instance :jnone)
(defun ArrayUtil.jstatic_instance ()
  (when (eq ArrayUtil.jcell_instance :jnone) (setq ArrayUtil.jcell_instance nil) (setq ArrayUtil.jcell_instance (ArrayUtil.jnew_0)))
  ArrayUtil.jcell_instance)
(defun ArrayUtil.jset_instance (value) (setq ArrayUtil.jcell_instance value))
(gv-define-simple-setter ArrayUtil.jstatic_instance ArrayUtil.jset_instance)

(defun ArrayUtil.jnew_0 ()
  (let ((this (make-instance 'ArrayUtil)))
    (ArrayUtil.jinit_0 this)
    this))

(defun ArrayUtil.jinit_0 (this)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
  this)

    
(defun ArrayUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ArrayUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_copyOf_2) (cl-defgeneric jm_copyOf_2 (this p1 p2)))
(cl-defmethod jm_copyOf_2 ((this ArrayUtil) l_original l_newLength)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_copyOfType_3 this l_original l_newLength (JR.className l_original))))))

    
(unless (fboundp 'jm_copyOfType_3) (cl-defgeneric jm_copyOfType_3 (this p1 p2 p3)))
(cl-defmethod jm_copyOfType_3 ((this ArrayUtil) l_original l_newLength l_newType)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.newArray nil l_newLength))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfbyte_2) (cl-defgeneric jm_copyOfbyte_2 (this p1 p2)))
(cl-defmethod jm_copyOfbyte_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "B" (JR.newArray 0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfshort_2) (cl-defgeneric jm_copyOfshort_2 (this p1 p2)))
(cl-defmethod jm_copyOfshort_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "S" (JR.newArray 0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfint_2) (cl-defgeneric jm_copyOfint_2 (this p1 p2)))
(cl-defmethod jm_copyOfint_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "I" (JR.newArray 0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOflong_2) (cl-defgeneric jm_copyOflong_2 (this p1 p2)))
(cl-defmethod jm_copyOflong_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "J" (JR.newArray 0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfchar_2) (cl-defgeneric jm_copyOfchar_2 (this p1 p2)))
(cl-defmethod jm_copyOfchar_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "C" (JR.newArray 0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOffloat_2) (cl-defgeneric jm_copyOffloat_2 (this p1 p2)))
(cl-defmethod jm_copyOffloat_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "F" (JR.newArray 0.0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfdouble_2) (cl-defgeneric jm_copyOfdouble_2 (this p1 p2)))
(cl-defmethod jm_copyOfdouble_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "D" (JR.newArray 0.0 l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_copyOfboolean_2) (cl-defgeneric jm_copyOfboolean_2 (this p1 p2)))
(cl-defmethod jm_copyOfboolean_2 ((this ArrayUtil) l_original l_newLength)
  (let (l_copy)
    (cl-block jreturn
        (setf l_copy (JR.tagArray "Z" (JR.newArray nil l_newLength)))
        (JR.arraycopy l_original 0 l_copy 0 (jm_min_2 (JR.lexicalField this 'f_mathUtil) (length l_original) l_newLength))
        (cl-return-from jreturn l_copy))))

    
(unless (fboundp 'jm_reverse_1) (cl-defgeneric jm_reverse_1 (this p1)))
(cl-defmethod jm_reverse_1 ((this ArrayUtil) l_intArray)
  (let (l_length l_temp l_size l_index)
    (cl-block jreturn
        (setf l_length (JR.i32 (- (length l_intArray) 1)))
        (setf l_temp 0)
        (setf l_size (JR.idiv l_length 2))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (<= l_index l_size)
                (cl-block jcontinue
            (setf l_temp (aref l_intArray l_index))
            (setf (aref l_intArray l_index) (aref l_intArray (JR.i32 (- l_length l_index))))
            (setf (aref l_intArray (JR.i32 (- l_length l_index))) l_temp))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_flip_3) (cl-defgeneric jm_flip_3 (this p1 p2 p3)))
(cl-defmethod jm_flip_3 ((this ArrayUtil) l_intArray l_width l_height)
  (let (l_length l_temp l_index l_rowIndex l_x l_y)
    (cl-block jreturn
        (setf l_length (JR.i32 (- l_height 1)))
        (setf l_temp 0)
        (setf l_index 0)
        (setf l_rowIndex 0)
        (progn
            (setf l_y 0)
            (cl-block jbreak (while (<= l_y (JR.idiv l_length 2))
                (cl-block jcontinue
            (progn
                (setf l_x 0)
                (cl-block jbreak (while (< l_x l_width)
                    (cl-block jcontinue
                (setf l_rowIndex (JR.i32 (* (JR.i32 (- l_length l_y)) l_width)))
                (setf l_index (JR.i32 (+ l_x (JR.i32 (* l_y l_width)))))
                (setf l_temp (aref l_intArray l_index))
                (setf (aref l_intArray l_index) (aref l_intArray (JR.i32 (+ l_rowIndex l_x))))
                (setf (aref l_intArray (JR.i32 (+ l_rowIndex l_x))) l_temp))
                    (setf l_x (JR.i32 (+ l_x 1)))))))
                (setf l_y (JR.i32 (+ l_y 1)))))))))

    
(unless (fboundp 'jm_toStringFromTwoDimensionaArray_1) (cl-defgeneric jm_toStringFromTwoDimensionaArray_1 (this p1)))
(cl-defmethod jm_toStringFromTwoDimensionaArray_1 ((this ArrayUtil) l_twoDimensionalIntArray)
  (let (l_stringBuffer l_commonSeps l_endIndex l_endIndex2 l_index2 l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_endIndex (length l_twoDimensionalIntArray))
        (setf l_endIndex2 (length (aref l_twoDimensionalIntArray 0)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_endIndex)
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_BRACE_OPEN))
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_endIndex2)
                    (cl-block jcontinue
                (jm_appendint_1 l_stringBuffer (JR.i32 (aref (aref l_twoDimensionalIntArray l_index) l_index2)))
                (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP)))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_BRACE_CLOSE))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_toStringFromObjectArray_1) (cl-defgeneric jm_toStringFromObjectArray_1 (this p1)))
(cl-defmethod jm_toStringFromObjectArray_1 ((this ArrayUtil) l_objectArray)
  (let (l_stringBuffer l_commonSeps l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_objectArray))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (aref l_objectArray l_index)))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_toStringFromByteArray_1) (cl-defgeneric jm_toStringFromByteArray_1 (this p1)))
(cl-defmethod jm_toStringFromByteArray_1 ((this ArrayUtil) l_byteArray)
  (let (l_stringBuffer l_commonSeps l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_byteArray))
                (cl-block jcontinue
            (jm_appendbyte_1 l_stringBuffer (aref l_byteArray l_index))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "ArrayUtil" "org.allbinary.util")

