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
;;;; package org.allbinary.logic.java.anyType.clazz

(defclass ClassUtil (JObject)
  ())

    
(defun ClassUtil.jnew_0 ()
  (let ((this (make-instance 'ClassUtil)))
    (ClassUtil.jinit_0 this)
    this))

(defun ClassUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ClassUtil.jm_viewAll_2__1 (l_anyType l_lineBreak)
  (let ()
    (cl-block jreturn
        (if (not (null l_anyType))
            (progn
            (cl-return-from jreturn (ClassUtil.jm_viewAll_2 (JR.className l_anyType) l_lineBreak)))
            (progn
            (cl-return-from jreturn "Object Null"))))))

    
(defun ClassUtil.jm_viewAll_2__2 (l_myClass l_lineBreak)
  (let (l_stringBuffer l_classes l_index)
    (cl-block jreturn
        (if (not (null l_myClass))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_classes (jm_getClasses_0 l_myClass))
            (jm_append_1 l_stringBuffer l_lineBreak)
            (jm_append_1 l_stringBuffer "Class: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 l_myClass))
            (jm_append_1 l_stringBuffer " uses ")
            (jm_appendint_1 l_stringBuffer (length l_classes))
            (jm_append_1 l_stringBuffer " other classes")
            (jm_append_1 l_stringBuffer l_lineBreak)
            (jm_append_1 l_stringBuffer l_lineBreak)
            (jm_append_1 l_stringBuffer "Classes: ")
            (jm_append_1 l_stringBuffer l_lineBreak)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_classes))
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer "Class: ")
                (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_classes l_index)))
                (jm_append_1 l_stringBuffer l_lineBreak))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_append_1 l_stringBuffer (InterfaceUtil.jm_viewAll_2 l_myClass l_lineBreak))
            (jm_append_1 l_stringBuffer l_lineBreak)
            (jm_append_1 l_stringBuffer (ConstructorUtil.jm_viewAll_2 l_myClass l_lineBreak))
            (jm_append_1 l_stringBuffer l_lineBreak)
            (jm_append_1 l_stringBuffer (MethodUtil.jm_viewAll_2 l_myClass l_lineBreak))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn "Class Null"))))))

(defun ClassUtil.jm_viewAll_2 (l_myClass l_lineBreak)
  (JR.overload (list
    (list (function ClassUtil.jm_viewAll_2__1) (list "L:Any" "S"))
    (list (function ClassUtil.jm_viewAll_2__2) (list "L:Class" "S"))) l_myClass l_lineBreak))


(JR.classPackage "ClassUtil" "org.allbinary.logic.java.anyType.clazz")

