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
;;;; package org.allbinary.game.paint

(defclass ColorFillPaintableFactory (JObject)
  ())

(defvar ColorFillPaintableFactory.jcell_instance :jnone)
(defun ColorFillPaintableFactory.jstatic_instance ()
  (when (eq ColorFillPaintableFactory.jcell_instance :jnone) (setq ColorFillPaintableFactory.jcell_instance nil) (setq ColorFillPaintableFactory.jcell_instance (ColorFillPaintableFactory.jnew_0)))
  ColorFillPaintableFactory.jcell_instance)
(defun ColorFillPaintableFactory.jset_instance (value) (setq ColorFillPaintableFactory.jcell_instance value))
(gv-define-simple-setter ColorFillPaintableFactory.jstatic_instance ColorFillPaintableFactory.jset_instance)

(defun ColorFillPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'ColorFillPaintableFactory)))
    (ColorFillPaintableFactory.jinit_0 this)
    this))

(defun ColorFillPaintableFactory.jinit_0 (this)
  this)

    
(defun ColorFillPaintableFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ColorFillPaintableFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this ColorFillPaintableFactory) l_basicColor l_forThreedCanvas)
  (let (l_operatingSystem)
    (cl-block jreturn
        (setf l_operatingSystem (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
        (if (jm_isOverScan_0 l_operatingSystem)
            (progn
            (cl-return-from jreturn (OverScanColorFillPaintable.jnew_1 l_basicColor)))
            (progn
            (cl-return-from jreturn (ColorFillPaintable.jnew_1 l_basicColor)))))))


(JR.classPackage "ColorFillPaintableFactory" "org.allbinary.game.paint")

