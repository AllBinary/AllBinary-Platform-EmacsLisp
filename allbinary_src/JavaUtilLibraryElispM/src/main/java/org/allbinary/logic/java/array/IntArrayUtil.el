;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.java.array

(defclass IntArrayUtil (JObject)
  ())

    
(defun IntArrayUtil.jnew_0 ()
  (let ((this (make-instance 'IntArrayUtil)))
    (IntArrayUtil.jinit_0 this)
    this))

(defun IntArrayUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun IntArrayUtil.jm_toString_1__1 (l_array)
  (let (l_stringBuffer l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_array))
                (cl-block jcontinue
            (jm_appendint_1 l_stringBuffer (aref l_array l_index))
            (if (< l_index (length l_array))
                (progn
                (jm_append_1 l_stringBuffer ", "))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(defun IntArrayUtil.jm_toString_1__2 (l_array)
  (let (l_stringBuffer l_index2 l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_array))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer "{")
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 (length (aref l_array l_index)))
                    (cl-block jcontinue
                (jm_appendint_1 l_stringBuffer (JR.i32 (aref (aref l_array l_index) l_index2)))
                (if (< l_index2 (JR.i32 (- (length (aref l_array l_index)) 1)))
                    (progn
                    (jm_append_1 l_stringBuffer ", "))))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (jm_append_1 l_stringBuffer "}")
            (if (< l_index (JR.i32 (- (length l_array) 1)))
                (progn
                (jm_append_1 l_stringBuffer (JR.unescape ", \\n")))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(defun IntArrayUtil.jm_toString_1__3 (l_array)
  (let (l_stringBuffer l_index3 l_index2 l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_array))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer "{")
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 (length (aref l_array l_index)))
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer "{")
                (progn
                    (setf l_index3 0)
                    (cl-block jbreak (while (< l_index3 (length (aref (aref l_array l_index) l_index2)))
                        (cl-block jcontinue
                    (jm_appendint_1 l_stringBuffer (JR.i32 (aref (aref (aref l_array l_index) l_index2) l_index3)))
                    (if (< l_index3 (JR.i32 (- (length (aref (aref l_array l_index) l_index2)) 1)))
                        (progn
                        (jm_append_1 l_stringBuffer ", "))))
                        (setf l_index3 (JR.i32 (+ l_index3 1))))))
                (jm_append_1 l_stringBuffer "}")
                (if (< l_index2 (JR.i32 (- (length (aref l_array l_index)) 1)))
                    (progn
                    (jm_append_1 l_stringBuffer ", "))))
                    (setf l_index2 (JR.i32 (+ l_index2 1))))))
            (jm_append_1 l_stringBuffer "}")
            (if (< l_index (JR.i32 (- (length l_array) 1)))
                (progn
                (jm_append_1 l_stringBuffer (JR.unescape ", \\n")))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

(defun IntArrayUtil.jm_toString_1 (l_array)
  (JR.overload (list
    (list (function IntArrayUtil.jm_toString_1__1) (list "[I"))
    (list (function IntArrayUtil.jm_toString_1__2) (list "[L"))
    (list (function IntArrayUtil.jm_toString_1__3) (list "[L"))) l_array))


(JR.classPackage "IntArrayUtil" "org.allbinary.logic.java.array")

