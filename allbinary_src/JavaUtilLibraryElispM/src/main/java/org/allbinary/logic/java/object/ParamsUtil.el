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

(defclass ParamsUtil (JObject)
  ())

    
(defun ParamsUtil.jnew_0 ()
  (let ((this (make-instance 'ParamsUtil)))
    (ParamsUtil.jinit_0 this)
    this))

(defun ParamsUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ParamsUtil.jm_viewParams_1 (l_params)
  (let (l_stringBuffer l_index)
    (cl-block jreturn
        (if (not (null l_params))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_params))
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer " ")
                (jm_append_1 l_stringBuffer (jm_getName_0 (aref l_params l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))
            (progn
            (cl-return-from jreturn "Params Null"))))))


(JR.classPackage "ParamsUtil" "org.allbinary.logic.java.anyType")

