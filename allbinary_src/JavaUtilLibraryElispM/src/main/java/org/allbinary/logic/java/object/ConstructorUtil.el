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
;;;; package org.allbinary.logic.java.anyType

(defclass ConstructorUtil (JObject)
  ())

    
(defun ConstructorUtil.jnew_0 ()
  (let ((this (make-instance 'ConstructorUtil)))
    (ConstructorUtil.jinit_0 this)
    this))

(defun ConstructorUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ConstructorUtil.jm_viewAll_2 (l_myClass l_lineBreak)
  (let (l_stringBuffer l_constructor l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_constructor (jm_getConstructors_0 l_myClass))
        (jm_append_1 l_stringBuffer "Constructors: ")
        (jm_append_1 l_stringBuffer l_lineBreak)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_constructor))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (ConstructorUtil.jm_view_2 (aref l_constructor l_index) l_lineBreak)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(defun ConstructorUtil.jm_view_2 (l_constructor l_lineBreak)
  (let (l_commonSeps l_stringBuffer l_classes l_index)
    (cl-block jreturn
        (if (not (null l_constructor))
            (progn
            (setf l_commonSeps (CommonSeps.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_constructor))
            (setf l_classes (jm_getParameterTypes_0 l_constructor))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_classes))
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
                (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_classes l_index)))
                (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COLON))
                (jm_appendint_1 l_stringBuffer l_index))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_append_1 l_stringBuffer l_lineBreak)
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn "Constructor Null"))))))


(JR.classPackage "ConstructorUtil" "org.allbinary.logic.java.anyType")

