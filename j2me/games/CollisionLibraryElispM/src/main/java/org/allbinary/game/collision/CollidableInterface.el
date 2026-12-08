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

(defclass CollidableInterface (JObject)
  ())

(JR.registerInterfaces (quote CollidableInterface) (quote (NamedInterface )))

(defun CollidableInterface.jnew_0 ()
  (let ((this (make-instance 'CollidableInterface)))
    (CollidableInterface.jinit_0 this)
    this))

(defun CollidableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isCollidable_1) (cl-defgeneric jm_isCollidable_1 (this p1)))
(cl-defmethod jm_isCollidable_1 ((this CollidableInterface) l_ownerLayer)
  (JR.throw (JR.newException "AbstractMethodError" "isCollidable")))

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableInterface) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (JR.throw (JR.newException "AbstractMethodError" "isCollision")))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableInterface) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (JR.throw (JR.newException "AbstractMethodError" "collide")))

    
(unless (fboundp 'jm_getCollisionTypeWith_1) (cl-defgeneric jm_getCollisionTypeWith_1 (this p1)))
(cl-defmethod jm_getCollisionTypeWith_1 ((this CollidableInterface) l_layerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getCollisionTypeWith")))
(JR.inheritStatics "CollidableInterface" "NamedInterface")


(JR.classPackage "CollidableInterface" "org.allbinary.game.collision")

