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
;;;; package org.allbinary.business.page

(defclass PageData (JObject)
  ((f_NAME :initform nil)))

(defvar PageData.jcell_instance :jnone)
(defun PageData.jstatic_instance ()
  (when (eq PageData.jcell_instance :jnone) (setq PageData.jcell_instance nil) (setq PageData.jcell_instance (PageData.jnew_0)))
  PageData.jcell_instance)
(defun PageData.jset_instance (value) (setq PageData.jcell_instance value))
(gv-define-simple-setter PageData.jstatic_instance PageData.jset_instance)

    
(defun PageData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PageData.jstatic_instance)))))

    
(defun PageData.jnew_0 ()
  (let ((this (make-instance 'PageData)))
    (PageData.jinit_0 this)
    this))

(defun PageData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "PAGE_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "PageData" "org.allbinary.business.page")

