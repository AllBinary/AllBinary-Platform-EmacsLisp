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
;;;; package org.allbinary.game.layer.pickup

(defclass IconLayer (AllBinaryLayer)
  ((f_animationInterface :initform nil)))

(defvar IconLayer.jcell_NULL_ICON_LAYER :jnone)
(defun IconLayer.jstatic_NULL_ICON_LAYER ()
  (when (eq IconLayer.jcell_NULL_ICON_LAYER :jnone) (setq IconLayer.jcell_NULL_ICON_LAYER nil) (setq IconLayer.jcell_NULL_ICON_LAYER (IconLayer.jnew_3 (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0) 0 0)))
  IconLayer.jcell_NULL_ICON_LAYER)
(defun IconLayer.jset_NULL_ICON_LAYER (value) (setq IconLayer.jcell_NULL_ICON_LAYER value))
(gv-define-simple-setter IconLayer.jstatic_NULL_ICON_LAYER IconLayer.jset_NULL_ICON_LAYER)

    
(defun IconLayer.jnew_3 (l_animationInterface l_width l_height)
  (let ((this (make-instance 'IconLayer)))
    (IconLayer.jinit_3 this l_animationInterface l_width l_height)
    this))

(defun IconLayer.jinit_3 (this l_animationInterface l_width l_height)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryLayer" 3 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) l_width l_height) (ViewPosition.jm_getInstanceD_0))
     nil)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this IconLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this IconLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_z))))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this IconLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))
(JR.inheritStatics "IconLayer" "AllBinaryLayer")


(JR.classPackage "IconLayer" "org.allbinary.game.layer.pickup")

