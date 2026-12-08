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
;;;; package org.allbinary.game.graphics.hud

(defclass HudGraphicsPosition (JObject)
  ((f_anchor :initform 0)
   (f_point :initform nil)))

(defvar HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION :jnone)
(defun HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION ()
  (when (eq HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION :jnone) (setq HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION nil) (setq HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION (HudGraphicsPosition.jnew_2 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 9)))
  HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION)
(defun HudGraphicsPosition.jset_NULL_HUD_GRAPHICS_POSITION (value) (setq HudGraphicsPosition.jcell_NULL_HUD_GRAPHICS_POSITION value))
(gv-define-simple-setter HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION HudGraphicsPosition.jset_NULL_HUD_GRAPHICS_POSITION)

    
(defun HudGraphicsPosition.jnew_2 (l_point l_anchor)
  (let ((this (make-instance 'HudGraphicsPosition)))
    (HudGraphicsPosition.jinit_2 this l_point l_anchor)
    this))

(defun HudGraphicsPosition.jinit_2 (this l_point l_anchor)
    
    (setf (slot-value this 'f_point) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
  (let ()
    (cl-block jreturn
        (jm_setAnchor_1 this l_anchor)
        (jm_setPoint_1 this l_point)))
  this)

    
(unless (fboundp 'jm_getAnchor_0) (cl-defgeneric jm_getAnchor_0 (this)))
(cl-defmethod jm_getAnchor_0 ((this HudGraphicsPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_anchor)))))

    
(unless (fboundp 'jm_setAnchor_1) (cl-defgeneric jm_setAnchor_1 (this p1)))
(cl-defmethod jm_setAnchor_1 ((this HudGraphicsPosition) l_anchor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anchor) l_anchor))))

    
(unless (fboundp 'jm_getPoint_0) (cl-defgeneric jm_getPoint_0 (this)))
(cl-defmethod jm_getPoint_0 ((this HudGraphicsPosition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_point)))))

    
(unless (fboundp 'jm_setPoint_1) (cl-defgeneric jm_setPoint_1 (this p1)))
(cl-defmethod jm_setPoint_1 ((this HudGraphicsPosition) l_point)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_point) l_point))))


(JR.classPackage "HudGraphicsPosition" "org.allbinary.game.graphics.hud")

