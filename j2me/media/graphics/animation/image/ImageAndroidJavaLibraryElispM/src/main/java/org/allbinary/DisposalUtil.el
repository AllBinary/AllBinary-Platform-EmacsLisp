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
;;;; package org.allbinary

(defclass DisposalUtil (JObject)
  ())

(defvar DisposalUtil.jcell_instance :jnone)
(defun DisposalUtil.jstatic_instance ()
  (when (eq DisposalUtil.jcell_instance :jnone) (setq DisposalUtil.jcell_instance nil) (setq DisposalUtil.jcell_instance (DisposalUtil.jnew_0)))
  DisposalUtil.jcell_instance)
(defun DisposalUtil.jset_instance (value) (setq DisposalUtil.jcell_instance value))
(gv-define-simple-setter DisposalUtil.jstatic_instance DisposalUtil.jset_instance)

(defun DisposalUtil.jnew_0 ()
  (let ((this (make-instance 'DisposalUtil)))
    (DisposalUtil.jinit_0 this)
    this))

(defun DisposalUtil.jinit_0 (this)
  this)

    
(defun DisposalUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DisposalUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_disposeImage_1) (cl-defgeneric jm_disposeImage_1 (this p1)))
(cl-defmethod jm_disposeImage_1 ((this DisposalUtil) l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_disposeResource_1) (cl-defgeneric jm_disposeResource_1 (this p1)))
(cl-defmethod jm_disposeResource_1 ((this DisposalUtil) l_resource)
  (let ()
    (cl-block jreturn
        (if (not (jm_isDisposed_0 l_resource))
            (progn
            (jm_dispose_0 l_resource))))))


(JR.classPackage "DisposalUtil" "org.allbinary")

