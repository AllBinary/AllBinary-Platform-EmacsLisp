;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.form

(defclass ItemIndexPaintable (JObject)
  ())

(defvar ItemIndexPaintable.jcell_instance :jnone)
(defun ItemIndexPaintable.jstatic_instance ()
  (when (eq ItemIndexPaintable.jcell_instance :jnone) (setq ItemIndexPaintable.jcell_instance nil) (setq ItemIndexPaintable.jcell_instance (ItemIndexPaintable.jnew_0)))
  ItemIndexPaintable.jcell_instance)
(defun ItemIndexPaintable.jset_instance (value) (setq ItemIndexPaintable.jcell_instance value))
(gv-define-simple-setter ItemIndexPaintable.jstatic_instance ItemIndexPaintable.jset_instance)

(defun ItemIndexPaintable.jnew_0 ()
  (let ((this (make-instance 'ItemIndexPaintable)))
    (ItemIndexPaintable.jinit_0 this)
    this))

(defun ItemIndexPaintable.jinit_0 (this)
  this)

    
(defun ItemIndexPaintable.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ItemIndexPaintable.jstatic_instance)))))

    
(unless (fboundp 'jm_paint_5) (cl-defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paint_5 ((this ItemIndexPaintable) l_graphics l_index l_item l_dx l_dy)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "ItemIndexPaintable" "org.allbinary.graphics.form")

