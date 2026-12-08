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

(defclass AnimationFrameToImageUtil (JObject)
  ())

(defvar AnimationFrameToImageUtil.jcell_instance :jnone)
(defun AnimationFrameToImageUtil.jstatic_instance ()
  (when (eq AnimationFrameToImageUtil.jcell_instance :jnone) (setq AnimationFrameToImageUtil.jcell_instance nil) (setq AnimationFrameToImageUtil.jcell_instance (AnimationFrameToImageUtil.jnew_0)))
  AnimationFrameToImageUtil.jcell_instance)
(defun AnimationFrameToImageUtil.jset_instance (value) (setq AnimationFrameToImageUtil.jcell_instance value))
(gv-define-simple-setter AnimationFrameToImageUtil.jstatic_instance AnimationFrameToImageUtil.jset_instance)

(defun AnimationFrameToImageUtil.jnew_0 ()
  (let ((this (make-instance 'AnimationFrameToImageUtil)))
    (AnimationFrameToImageUtil.jinit_0 this)
    this))

(defun AnimationFrameToImageUtil.jinit_0 (this)
  this)

    
(defun AnimationFrameToImageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnimationFrameToImageUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceTranslate_3) (cl-defgeneric jm_getInstanceTranslate_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstanceTranslate_3 ((this AnimationFrameToImageUtil) l_width l_height l_animationInterface)
  (let (l_image l_graphics l_tranlateX l_tranlateY)
    (cl-block jreturn
        (setf l_image (jm_get_3 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.className (AnimationFrameToImageUtil.jstatic_instance)) (ash (JR.i32 (* l_width 3)) (- (logand 1 31))) (ash (JR.i32 (* l_height 3)) (- (logand 1 31)))))
        (setf l_graphics (jm_getGraphics_0 l_image))
        (setf l_tranlateX (ash l_width (- (logand 2 31))))
        (setf l_tranlateY (ash l_height (- (logand 2 31))))
        (jm_translate_2 l_graphics l_tranlateX l_tranlateY)
        (jm_paintXY_3 l_animationInterface l_graphics 0 0)
        (jm_translate_2 l_graphics (JR.i32 (- l_tranlateX)) (JR.i32 (- l_tranlateY)))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_getInstanceWH_3) (cl-defgeneric jm_getInstanceWH_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstanceWH_3 ((this AnimationFrameToImageUtil) l_width l_height l_animationInterface)
  (let (l_image l_graphics)
    (cl-block jreturn
        (setf l_image (jm_get_3 (GameFeatureImageCacheFactory.jm_getInstance_0) (JR.className (AnimationFrameToImageUtil.jstatic_instance)) l_width l_height))
        (setf l_graphics (jm_getGraphics_0 l_image))
        (jm_paintXY_3 l_animationInterface l_graphics 0 0)
        (cl-return-from jreturn l_image))))


(JR.classPackage "AnimationFrameToImageUtil" "org.allbinary.image")

