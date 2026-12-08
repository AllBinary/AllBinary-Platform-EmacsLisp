;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.string

(defclass StringMaker (JObject)
  ((f_charArray :initform nil)
   (f_currentLength :initform 0)))

    
(defun StringMaker.jnew_0 ()
  (let ((this (make-instance 'StringMaker)))
    (StringMaker.jinit_0 this)
    this))

(defun StringMaker.jinit_0 (this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_charArray) (JR.tagArray "C" (JR.newArray 0 20)))))
  this)

    
(unless (fboundp 'jm_append_1) (cl-defgeneric jm_append_1 (this p1)))
(cl-defmethod jm_append_1 ((this StringMaker) l_string)
  (let (l_stringLength)
    (cl-block jreturn
        (setf l_stringLength (length l_string))
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentLength) l_stringLength)))
        (JR.getChars l_string 0 l_stringLength (JR.lexicalField this 'f_charArray) (JR.lexicalField this 'f_currentLength))
        (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) l_stringLength)))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendchar_1) (cl-defgeneric jm_appendchar_1 (this p1)))
(cl-defmethod jm_appendchar_1 ((this StringMaker) l_c)
  (let ()
    (cl-block jreturn
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1)))
        (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) l_c)
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendCharArray_3) (cl-defgeneric jm_appendCharArray_3 (this p1 p2 p3)))
(cl-defmethod jm_appendCharArray_3 ((this StringMaker) l_charArray l_start l_end)
  (let (l_index)
    (cl-block jreturn
        (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentLength) (JR.i32 (- l_end l_start)))))
        (progn
            (setf l_index l_start)
            (cl-block jbreak (while (< l_index l_end)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) (aref l_charArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendbyte_1) (cl-defgeneric jm_appendbyte_1 (this p1)))
(cl-defmethod jm_appendbyte_1 ((this StringMaker) l_b)
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.str l_b))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendshort_1) (cl-defgeneric jm_appendshort_1 (this p1)))
(cl-defmethod jm_appendshort_1 ((this StringMaker) l_b)
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.str l_b))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendint_1) (cl-defgeneric jm_appendint_1 (this p1)))
(cl-defmethod jm_appendint_1 ((this StringMaker) l_i)
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.str l_i))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendlong_1) (cl-defgeneric jm_appendlong_1 (this p1)))
(cl-defmethod jm_appendlong_1 ((this StringMaker) l_l)
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.str l_l))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendfloat_1) (cl-defgeneric jm_appendfloat_1 (this p1)))
(cl-defmethod jm_appendfloat_1 ((this StringMaker) l_f)
  (let ()
    (cl-block jreturn
        (jm_append_1 this (JR.float l_f))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_appendboolean_1) (cl-defgeneric jm_appendboolean_1 (this p1)))
(cl-defmethod jm_appendboolean_1 ((this StringMaker) l_bool)
  (let ()
    (cl-block jreturn
        (if l_bool
            (progn
            (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 4)))
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?t)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?r)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?u)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?e))
            (progn
            (jm_ensureCapacity_1 this (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 5)))
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?f)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?a)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?l)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?s)
            (setf (aref (JR.lexicalField this 'f_charArray) (prog1 (JR.lexicalField this 'f_currentLength) (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (+ (JR.lexicalField this 'f_currentLength) 1))))) ?e)))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_ensureCapacity_1) (cl-defgeneric jm_ensureCapacity_1 (this p1)))
(cl-defmethod jm_ensureCapacity_1 ((this StringMaker) l_minSize)
  (let (l_oldCapacity l_newCapacity l_copy l_min)
    (cl-block jreturn
        (setf l_oldCapacity (length (JR.lexicalField this 'f_charArray)))
        (if (> l_minSize l_oldCapacity)
            (progn
            (setf l_newCapacity (JR.i32 (* l_oldCapacity 3)))
            (if (< l_newCapacity l_minSize)
                (progn
                (setf l_newCapacity l_minSize)))
            (setf l_copy (JR.tagArray "C" (JR.newArray 0 l_newCapacity)))
            (setf l_min (jm_min_2 this (length (JR.lexicalField this 'f_charArray)) l_newCapacity))
            (JR.arraycopy (JR.lexicalField this 'f_charArray) 0 l_copy 0 l_min)
            (setf (JR.lexicalField this 'f_charArray) l_copy))))))

    
(unless (fboundp 'jm_min_2) (cl-defgeneric jm_min_2 (this p1 p2)))
(cl-defmethod jm_min_2 ((this StringMaker) l_value l_value2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (<= l_value l_value2) l_value l_value2)))))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this StringMaker) l_start l_end)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentLength) (JR.i32 (- (JR.lexicalField this 'f_currentLength) (JR.i32 (- l_end l_start)))))
        (cl-return-from jreturn this))))

    
(unless (fboundp 'jm_length_0) (cl-defgeneric jm_length_0 (this)))
(cl-defmethod jm_length_0 ((this StringMaker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentLength)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this StringMaker))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.fromChars (JR.lexicalField this 'f_charArray) 0 (JR.lexicalField this 'f_currentLength))))))


(JR.classPackage "StringMaker" "org.allbinary.logic.string")

