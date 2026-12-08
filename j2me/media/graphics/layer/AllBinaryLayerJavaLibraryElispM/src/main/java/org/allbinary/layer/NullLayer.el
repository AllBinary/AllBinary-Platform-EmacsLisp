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
;;;; package org.allbinary.layer

(defclass NullLayer (Layer)
  ())

(defvar NullLayer.jcell_instance :jnone)
(defun NullLayer.jstatic_instance ()
  (when (eq NullLayer.jcell_instance :jnone) (setq NullLayer.jcell_instance nil) (setq NullLayer.jcell_instance (NullLayer.jnew_0)))
  NullLayer.jcell_instance)
(defun NullLayer.jset_instance (value) (setq NullLayer.jcell_instance value))
(gv-define-simple-setter NullLayer.jstatic_instance NullLayer.jset_instance)

    
(defun NullLayer.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullLayer.jstatic_instance)))))

    
(defun NullLayer.jnew_0 ()
  (let ((this (make-instance 'NullLayer)))
    (NullLayer.jinit_0 this)
    this))

(defun NullLayer.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Layer" 2 this 0 0) nil)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NullLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "NullLayer" "Layer")


(JR.classPackage "NullLayer" "org.allbinary.layer")

