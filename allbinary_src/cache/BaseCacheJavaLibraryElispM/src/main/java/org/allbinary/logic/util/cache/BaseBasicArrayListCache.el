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
;;;; package org.allbinary.logic.util.cache

(defclass BaseBasicArrayListCache (JObject)
  ((f_list :initform nil)))

(defun BaseBasicArrayListCache.jnew_0 ()
  (let ((this (make-instance 'BaseBasicArrayListCache)))
    (BaseBasicArrayListCache.jinit_0 this)
    this))

(defun BaseBasicArrayListCache.jinit_0 (this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this BaseBasicArrayListCache))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "S: ")
        (jm_appendint_1 l_stringBuffer (jm_size_0 (JR.lexicalField this 'f_list)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "BaseBasicArrayListCache" "org.allbinary.logic.util.cache")

