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

(defclass CollisionHelper (JObject)
  ((f_sourceLayerInterface :initform nil)))

    
(defun CollisionHelper.jnew_1 (l_sourceLayerInterface)
  (let ((this (make-instance 'CollisionHelper)))
    (CollisionHelper.jinit_1 this l_sourceLayerInterface)
    this))

(defun CollisionHelper.jinit_1 (this l_sourceLayerInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sourceLayerInterface) l_sourceLayerInterface)))
  this)

    
(unless (fboundp 'jm_isCollidable_1) (cl-defgeneric jm_isCollidable_1 (this p1)))
(cl-defmethod jm_isCollidable_1 ((this CollisionHelper) l_layerInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getOwnerLayerInterface_0) (cl-defgeneric jm_getOwnerLayerInterface_0 (this)))
(cl-defmethod jm_getOwnerLayerInterface_0 ((this CollisionHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sourceLayerInterface)))))

    
(unless (fboundp 'jm_setOwnerLayerInterface_1) (cl-defgeneric jm_setOwnerLayerInterface_1 (this p1)))
(cl-defmethod jm_setOwnerLayerInterface_1 ((this CollisionHelper) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sourceLayerInterface) l_sourceLayerInterface))))


(JR.classPackage "CollisionHelper" "org.allbinary.game.collision")

