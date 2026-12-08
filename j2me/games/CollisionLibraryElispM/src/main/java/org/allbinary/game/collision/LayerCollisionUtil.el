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
;;;; package org.allbinary.game.collision

(defclass LayerCollisionUtil (JObject)
  ((f_collisionProcessor :initform nil)))

(defvar LayerCollisionUtil.jcell_instance :jnone)
(defun LayerCollisionUtil.jstatic_instance ()
  (when (eq LayerCollisionUtil.jcell_instance :jnone) (setq LayerCollisionUtil.jcell_instance nil) (setq LayerCollisionUtil.jcell_instance (LayerCollisionUtil.jnew_0)))
  LayerCollisionUtil.jcell_instance)
(defun LayerCollisionUtil.jset_instance (value) (setq LayerCollisionUtil.jcell_instance value))
(gv-define-simple-setter LayerCollisionUtil.jstatic_instance LayerCollisionUtil.jset_instance)

    
(defun LayerCollisionUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerCollisionUtil.jstatic_instance)))))

    
(defun LayerCollisionUtil.jnew_0 ()
  (let ((this (make-instance 'LayerCollisionUtil)))
    (LayerCollisionUtil.jinit_0 this)
    this))

(defun LayerCollisionUtil.jinit_0 (this)
    
  (let (l_features l_gameFeatureFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (if (and (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0)) (not (jm_isFeature_1 l_features (slot-value l_gameFeatureFactory 'f_COLLISIONS_FORCED_TWO_DIMENSIONAL))))
            (progn
            (setf (JR.lexicalField this 'f_collisionProcessor) (CollisionThreedProcessor.jnew_0)))
            (progn
            (setf (JR.lexicalField this 'f_collisionProcessor) (Collision2DProcessor.jnew_0))))))
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this LayerCollisionUtil) l_myLayer l_myLayer2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isCollision_2 (JR.lexicalField this 'f_collisionProcessor) l_myLayer l_myLayer2)))))


(JR.classPackage "LayerCollisionUtil" "org.allbinary.game.collision")

