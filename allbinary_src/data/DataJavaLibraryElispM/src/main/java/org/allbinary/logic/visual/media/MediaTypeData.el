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
;;;; package org.allbinary.logic.visual.media

(defclass MediaTypeData (JObject)
  ((f_RESIZABLE_MEDIA :initform nil)
   (f_NOT_RESIZABLE_MEDIA :initform nil)))

(defvar MediaTypeData.jcell_instance :jnone)
(defun MediaTypeData.jstatic_instance ()
  (when (eq MediaTypeData.jcell_instance :jnone) (setq MediaTypeData.jcell_instance nil) (setq MediaTypeData.jcell_instance (MediaTypeData.jnew_0)))
  MediaTypeData.jcell_instance)
(defun MediaTypeData.jset_instance (value) (setq MediaTypeData.jcell_instance value))
(gv-define-simple-setter MediaTypeData.jstatic_instance MediaTypeData.jset_instance)

    
(defun MediaTypeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MediaTypeData.jstatic_instance)))))

    
(defun MediaTypeData.jnew_0 ()
  (let ((this (make-instance 'MediaTypeData)))
    (MediaTypeData.jinit_0 this)
    this))

(defun MediaTypeData.jinit_0 (this)
    (setf (slot-value this 'f_RESIZABLE_MEDIA) "RESIZABLE_MEDIA")
    (setf (slot-value this 'f_NOT_RESIZABLE_MEDIA) "NOT_RESIZABLE_MEDIA")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "MediaTypeData" "org.allbinary.logic.visual.media")

