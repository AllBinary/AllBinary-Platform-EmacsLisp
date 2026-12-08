;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.thread

(defclass BaseImageLoadingProcessor (JObject)
  ())

(defvar BaseImageLoadingProcessor.jcell_instance :jnone)
(defun BaseImageLoadingProcessor.jstatic_instance ()
  (when (eq BaseImageLoadingProcessor.jcell_instance :jnone) (setq BaseImageLoadingProcessor.jcell_instance nil) (setq BaseImageLoadingProcessor.jcell_instance (BaseImageLoadingProcessor.jnew_0)))
  BaseImageLoadingProcessor.jcell_instance)
(defun BaseImageLoadingProcessor.jset_instance (value) (setq BaseImageLoadingProcessor.jcell_instance value))
(gv-define-simple-setter BaseImageLoadingProcessor.jstatic_instance BaseImageLoadingProcessor.jset_instance)

(defun BaseImageLoadingProcessor.jnew_0 ()
  (let ((this (make-instance 'BaseImageLoadingProcessor)))
    (BaseImageLoadingProcessor.jinit_0 this)
    this))

(defun BaseImageLoadingProcessor.jinit_0 (this)
  this)

    
(defun BaseImageLoadingProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BaseImageLoadingProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_runTask_0) (cl-defgeneric jm_runTask_0 (this)))
(cl-defmethod jm_runTask_0 ((this BaseImageLoadingProcessor))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "BaseImageLoadingProcessor" "org.allbinary.thread")

