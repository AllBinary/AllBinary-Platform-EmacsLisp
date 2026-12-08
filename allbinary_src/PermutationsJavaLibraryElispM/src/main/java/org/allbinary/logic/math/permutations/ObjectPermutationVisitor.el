;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.math.permutations

(defclass ObjectPermutationVisitor (Visitor)
  ((f_data :initform nil)
   (f_stringBuilder :initform nil)))

    
(defun ObjectPermutationVisitor.jnew_1 (l_data)
  (let ((this (make-instance 'ObjectPermutationVisitor)))
    (ObjectPermutationVisitor.jinit_1 this l_data)
    this))

(defun ObjectPermutationVisitor.jinit_1 (this l_data)
  (JR.superInit "Visitor" 0 this)
    
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_data) l_data)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this ObjectPermutationVisitor) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_delete_2 (JR.lexicalField this 'f_stringBuilder) 0 (jm_length_0 (JR.lexicalField this 'f_stringBuilder)))
        (jm_print_2 this (JR.lexicalField this 'f_data) (JR.lexicalField this 'f_stringBuilder))
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_print_1) (cl-defgeneric jm_print_1 (this p1)))
(cl-defmethod jm_print_1 ((this ObjectPermutationVisitor) l_data)
  (let (l_stringBuilder)
    (cl-block jreturn
        (setf l_stringBuilder (StringMaker.jnew_0))
        (jm_print_2 this l_data l_stringBuilder))))

    
(unless (fboundp 'jm_print_2) (cl-defgeneric jm_print_2 (this p1 p2)))
(cl-defmethod jm_print_2 ((this ObjectPermutationVisitor) l_data l_stringBuilder)
  (let (l_tsUtil l_size l_i)
    (cl-block jreturn
        (setf l_tsUtil (TsUtil.jm_getInstance_0))
        (setf l_size (length l_data))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (jm_appendint_1 l_stringBuilder (jm_hashCode_1 l_tsUtil (aref l_data l_i)))
            (jm_append_1 l_stringBuilder (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (JR.println (jm_toString_0 l_stringBuilder)))))
(JR.inheritStatics "ObjectPermutationVisitor" "Visitor")


(JR.classPackage "ObjectPermutationVisitor" "org.allbinary.logic.math.permutations")

