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
;;;; package org.allbinary.media.image

(defclass ImageScaleUtil (JObject)
  ())

(defvar ImageScaleUtil.jcell_instance :jnone)
(defun ImageScaleUtil.jstatic_instance ()
  (when (eq ImageScaleUtil.jcell_instance :jnone) (setq ImageScaleUtil.jcell_instance nil) (setq ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(defun ImageScaleUtil.jset_instance (value) (setq ImageScaleUtil.jcell_instance value))
(gv-define-simple-setter ImageScaleUtil.jstatic_instance ImageScaleUtil.jset_instance)

    
(defun ImageScaleUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageScaleUtil.jstatic_instance)))))

    
(defun ImageScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageScaleUtil)))
    (ImageScaleUtil.jinit_0 this)
    this))

(defun ImageScaleUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImage2_7) (cl-defgeneric jm_createImage2_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_createImage2_7 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createImage3_8 this l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached t)))))

    
(unless (fboundp 'jm_createImage3_8) (cl-defgeneric jm_createImage3_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_createImage3_8 ((this ImageScaleUtil) l_imageCache l_originalImage l_scaleNominatorX l_scaleDenominatorX l_scaleNominatorY l_scaleDenominatorY l_cached l_mutable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_originalImage))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

