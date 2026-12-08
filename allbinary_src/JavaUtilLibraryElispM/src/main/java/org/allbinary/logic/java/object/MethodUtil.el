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

(defclass MethodUtil (JObject)
  ())

    
(defun MethodUtil.jnew_0 ()
  (let ((this (make-instance 'MethodUtil)))
    (MethodUtil.jinit_0 this)
    this))

(defun MethodUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun MethodUtil.jm_viewAll_2 (l_myClass l_lineBreak)
  (let (l_stringBuffer l_method l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_method (jm_getMethods_0 l_myClass))
        (jm_append_1 l_stringBuffer "Methods: ")
        (jm_append_1 l_stringBuffer l_lineBreak)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_method))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getReturnType_0 (aref l_method l_index))))
            (jm_append_1 l_stringBuffer " ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_method l_index)))
            (jm_append_1 l_stringBuffer "(")
            (ParamsUtil.jm_viewParams_1 (jm_getParameterTypes_0 (aref l_method l_index)))
            (jm_append_1 l_stringBuffer ")")
            (jm_append_1 l_stringBuffer l_lineBreak))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "MethodUtil" "org.allbinary.logic.java.anyType")

