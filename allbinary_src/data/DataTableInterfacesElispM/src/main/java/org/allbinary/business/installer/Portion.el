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
;;;; package org.allbinary.business.installer

(defclass Portion (JObject)
  ((f_current :initform nil)
   (f_total :initform nil)))

    
(defun Portion.jnew_1 (l_hashMap)
  (let ((this (make-instance 'Portion)))
    (Portion.jinit_1 this l_hashMap)
    this))

(defun Portion.jinit_1 (this l_hashMap)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_current) (jm_get_1 l_hashMap "current"))
        (setf (JR.lexicalField this 'f_total) (jm_get_1 l_hashMap "total"))))
  this)

    
(unless (fboundp 'jm_getCurrent_0) (cl-defgeneric jm_getCurrent_0 (this)))
(cl-defmethod jm_getCurrent_0 ((this Portion))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_current)))))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this Portion))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_total)))))


(JR.classPackage "Portion" "org.allbinary.business.installer")

