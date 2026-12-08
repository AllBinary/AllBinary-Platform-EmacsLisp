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
;;;; package org.allbinary.image

(defclass PaintableToImageUtil (JObject)
  ())

(defvar PaintableToImageUtil.jcell_instance :jnone)
(defun PaintableToImageUtil.jstatic_instance ()
  (when (eq PaintableToImageUtil.jcell_instance :jnone) (setq PaintableToImageUtil.jcell_instance nil) (setq PaintableToImageUtil.jcell_instance (PaintableToImageUtil.jnew_0)))
  PaintableToImageUtil.jcell_instance)
(defun PaintableToImageUtil.jset_instance (value) (setq PaintableToImageUtil.jcell_instance value))
(gv-define-simple-setter PaintableToImageUtil.jstatic_instance PaintableToImageUtil.jset_instance)

(defun PaintableToImageUtil.jnew_0 ()
  (let ((this (make-instance 'PaintableToImageUtil)))
    (PaintableToImageUtil.jinit_0 this)
    this))

(defun PaintableToImageUtil.jinit_0 (this)
  this)

    
(defun PaintableToImageUtil.jm_getImage_3 (l_paintableInterface l_width l_height)
  (let (l_image l_graphics)
    (cl-block jreturn
        (setf l_image (jm_get_3 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.className (PaintableToImageUtil.jstatic_instance)) l_width l_height))
        (setf l_graphics (jm_getGraphics_0 l_image))
        (jm_paint_1 l_paintableInterface l_graphics)
        (cl-return-from jreturn l_image))))


(JR.classPackage "PaintableToImageUtil" "org.allbinary.image")

