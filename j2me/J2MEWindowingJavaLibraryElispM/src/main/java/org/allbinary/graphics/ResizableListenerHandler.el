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
;;;; package org.allbinary.graphics

(defclass ResizableListenerHandler (JObject)
  ())

(defvar ResizableListenerHandler.jcell_instance :jnone)
(defun ResizableListenerHandler.jstatic_instance ()
  (when (eq ResizableListenerHandler.jcell_instance :jnone) (setq ResizableListenerHandler.jcell_instance nil) (setq ResizableListenerHandler.jcell_instance (ResizableListenerHandler.jnew_0)))
  ResizableListenerHandler.jcell_instance)
(defun ResizableListenerHandler.jset_instance (value) (setq ResizableListenerHandler.jcell_instance value))
(gv-define-simple-setter ResizableListenerHandler.jstatic_instance ResizableListenerHandler.jset_instance)

(defun ResizableListenerHandler.jnew_0 ()
  (let ((this (make-instance 'ResizableListenerHandler)))
    (ResizableListenerHandler.jinit_0 this)
    this))

(defun ResizableListenerHandler.jinit_0 (this)
  this)

    
(defun ResizableListenerHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ResizableListenerHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_setListener_1) (cl-defgeneric jm_setListener_1 (this p1)))
(cl-defmethod jm_setListener_1 ((this ResizableListenerHandler) l_resizableListenerInterface)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fire_1) (cl-defgeneric jm_fire_1 (this p1)))
(cl-defmethod jm_fire_1 ((this ResizableListenerHandler) l_isFullScreen)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fireEvent_1) (cl-defgeneric jm_fireEvent_1 (this p1)))
(cl-defmethod jm_fireEvent_1 ((this ResizableListenerHandler) l_value)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ResizableListenerHandler" "org.allbinary.graphics")

