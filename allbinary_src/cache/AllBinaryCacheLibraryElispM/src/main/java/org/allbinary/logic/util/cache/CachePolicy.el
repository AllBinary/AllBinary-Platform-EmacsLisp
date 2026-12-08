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

(defclass CachePolicy (JObject)
  ((f_name :initform nil)
   (f_maxTime :initform 0)
   (f_maxSize :initform 0)))

    
(defun CachePolicy.jnew_3 (l_name l_maxTime l_maxSize)
  (let ((this (make-instance 'CachePolicy)))
    (CachePolicy.jinit_3 this l_name l_maxTime l_maxSize)
    this))

(defun CachePolicy.jinit_3 (this l_name l_maxTime l_maxSize)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (jm_setMaxTime_1 this l_maxTime)
        (jm_setMaxSize_1 this l_maxSize)))
  this)

    
(unless (fboundp 'jm_getMaxTime_0) (cl-defgeneric jm_getMaxTime_0 (this)))
(cl-defmethod jm_getMaxTime_0 ((this CachePolicy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxTime)))))

    
(unless (fboundp 'jm_setMaxTime_1) (cl-defgeneric jm_setMaxTime_1 (this p1)))
(cl-defmethod jm_setMaxTime_1 ((this CachePolicy) l_maxTime)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxTime) l_maxTime))))

    
(unless (fboundp 'jm_getMaxSize_0) (cl-defgeneric jm_getMaxSize_0 (this)))
(cl-defmethod jm_getMaxSize_0 ((this CachePolicy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxSize)))))

    
(unless (fboundp 'jm_setMaxSize_1) (cl-defgeneric jm_setMaxSize_1 (this p1)))
(cl-defmethod jm_setMaxSize_1 ((this CachePolicy) l_maxSize)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxSize) l_maxSize))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this CachePolicy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "CachePolicy" "org.allbinary.logic.util.cache")

