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

(defclass SourceCollisionHelper (CollisionHelper)
  ())

    
(defun SourceCollisionHelper.jnew_1 (l_layerInterface)
  (let ((this (make-instance 'SourceCollisionHelper)))
    (SourceCollisionHelper.jinit_1 this l_layerInterface)
    this))

(defun SourceCollisionHelper.jinit_1 (this l_layerInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollisionHelper" 1 this l_layerInterface) nil)))
  this)

    
(unless (fboundp 'jm_isCollidable_1) (cl-defgeneric jm_isCollidable_1 (this p1)))
(cl-defmethod jm_isCollidable_1 ((this SourceCollisionHelper) l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_layerInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_sourceLayerInterface) l_layerInterface))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "SourceCollisionHelper" "CollisionHelper")


(JR.classPackage "SourceCollisionHelper" "org.allbinary.game.collision")

