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

(defclass CollidableNeverCollideBehavior (CollidableBaseBehavior)
  ())

    
(defun CollidableNeverCollideBehavior.jnew_1 (l_isCollidable)
  (let ((this (make-instance 'CollidableNeverCollideBehavior)))
    (CollidableNeverCollideBehavior.jinit_1 this l_isCollidable)
    this))

(defun CollidableNeverCollideBehavior.jinit_1 (this l_isCollidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableBaseBehavior" 1 this l_isCollidable) nil)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableNeverCollideBehavior) l_ownerLayer l_allbinaryCollidableLayer)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_allbinaryCollidableLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_allbinaryCollidableLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableNeverCollideBehavior) l_ownerLayer l_allbinaryCollidableLayer)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_allbinaryCollidableLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_allbinaryCollidableLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableNeverCollideBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (cl-defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(cl-defmethod jm_isCollisionInterface_2 ((this CollidableNeverCollideBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "CollidableNeverCollideBehavior" "CollidableBaseBehavior")


(JR.classPackage "CollidableNeverCollideBehavior" "org.allbinary.game.collision")

