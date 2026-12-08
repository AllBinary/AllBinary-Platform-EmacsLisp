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
;;;; package org.allbinary.graphics.paint

(defclass LocationPaintable (JObject)
  ())

(JR.registerInterfaces (quote LocationPaintable) (quote (LocationPaintableInterface )))

(defvar LocationPaintable.jcell_instance :jnone)
(defun LocationPaintable.jstatic_instance ()
  (when (eq LocationPaintable.jcell_instance :jnone) (setq LocationPaintable.jcell_instance nil) (setq LocationPaintable.jcell_instance (LocationPaintable.jnew_0)))
  LocationPaintable.jcell_instance)
(defun LocationPaintable.jset_instance (value) (setq LocationPaintable.jcell_instance value))
(gv-define-simple-setter LocationPaintable.jstatic_instance LocationPaintable.jset_instance)

(defun LocationPaintable.jnew_0 ()
  (let ((this (make-instance 'LocationPaintable)))
    (LocationPaintable.jinit_0 this)
    this))

(defun LocationPaintable.jinit_0 (this)
  this)

    
(defun LocationPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LocationPaintable.jstatic_instance)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LocationPaintable) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "LocationPaintable" "LocationPaintableInterface")


(JR.classPackage "LocationPaintable" "org.allbinary.graphics.paint")

