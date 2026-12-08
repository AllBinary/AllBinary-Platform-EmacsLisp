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
;;;; package org.allbinary.input.motion.button

(defclass TouchScreenTypeFactory (JObject)
  ())

(defvar TouchScreenTypeFactory.jcell_instance :jnone)
(defun TouchScreenTypeFactory.jstatic_instance ()
  (when (eq TouchScreenTypeFactory.jcell_instance :jnone) (setq TouchScreenTypeFactory.jcell_instance nil) (setq TouchScreenTypeFactory.jcell_instance (TouchScreenTypeFactory.jnew_0)))
  TouchScreenTypeFactory.jcell_instance)
(defun TouchScreenTypeFactory.jset_instance (value) (setq TouchScreenTypeFactory.jcell_instance value))
(gv-define-simple-setter TouchScreenTypeFactory.jstatic_instance TouchScreenTypeFactory.jset_instance)

    
(defun TouchScreenTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TouchScreenTypeFactory.jstatic_instance)))))

    
(defun TouchScreenTypeFactory.jnew_0 ()
  (let ((this (make-instance 'TouchScreenTypeFactory)))
    (TouchScreenTypeFactory.jinit_0 this)
    this))

(defun TouchScreenTypeFactory.jinit_0 (this)
  (let (l_touchScreenFactory)
    (cl-block jreturn
        (setf l_touchScreenFactory (TouchScreenFactory.jm_getInstance_0))
        (jm_setTouch_1 l_touchScreenFactory nil)))
  this)


(JR.classPackage "TouchScreenTypeFactory" "org.allbinary.input.motion.button")

