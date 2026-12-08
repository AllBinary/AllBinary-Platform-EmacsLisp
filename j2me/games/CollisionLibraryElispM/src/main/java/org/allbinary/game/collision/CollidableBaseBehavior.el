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

(defclass CollidableBaseBehavior (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_layerCollisionUtil :initform nil)
   (f_collidable :initform nil)))

(JR.registerInterfaces (quote CollidableBaseBehavior) (quote (CollidableInterface )))

    
(defun CollidableBaseBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableBaseBehavior)))
    (CollidableBaseBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableBaseBehavior.jinit_1 (this l_collidable)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_layerCollisionUtil) (LayerCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_collidable) t)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_collidable) l_collidable)))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this CollidableBaseBehavior))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this CollidableBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_setCollidable_1) (cl-defgeneric jm_setCollidable_1 (this p1)))
(cl-defmethod jm_setCollidable_1 ((this CollidableBaseBehavior) l_collidable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_collidable) l_collidable))))

    
(unless (fboundp 'jm_isCollidable_1) (cl-defgeneric jm_isCollidable_1 (this p1)))
(cl-defmethod jm_isCollidable_1 ((this CollidableBaseBehavior) l_ownerLayer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_collidable)))))

    
(unless (fboundp 'jm_collide_2) (cl-defgeneric jm_collide_2 (this p1 p2)))
(cl-defmethod jm_collide_2 ((this CollidableBaseBehavior) l_ownerLayer l_allbinaryCollidableLayer)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)) (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP)) (JR.className this))))))))

    
(unless (fboundp 'jm_isCollision_2) (cl-defgeneric jm_isCollision_2 (this p1 p2)))
(cl-defmethod jm_isCollision_2 ((this CollidableBaseBehavior) l_ownerLayer l_collisionLayer)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isCollision_2 (JR.lexicalField this 'f_layerCollisionUtil) l_ownerLayer l_collisionLayer)))))

    
(unless (fboundp 'jm_isCollisionInterface_2) (cl-defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(cl-defmethod jm_isCollisionInterface_2 ((this CollidableBaseBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isCollision_2 (JR.lexicalField this 'f_layerCollisionUtil) l_ownerLayer l_collidableInterfaceCompositeInterface)))))

    
(unless (fboundp 'jm_collideInterface_2) (cl-defgeneric jm_collideInterface_2 (this p1 p2)))
(cl-defmethod jm_collideInterface_2 ((this CollidableBaseBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_paint_2) (cl-defgeneric jm_paint_2 (this p1 p2)))
(cl-defmethod jm_paint_2 ((this CollidableBaseBehavior) l_ownerLayer l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCollisionTypeWith_1) (cl-defgeneric jm_getCollisionTypeWith_1 (this p1)))
(cl-defmethod jm_getCollisionTypeWith_1 ((this CollidableBaseBehavior) l_layerInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (CollisionTypeFactory.jm_getInstance_0) 'f_NONE)))))
(JR.inheritStatics "CollidableBaseBehavior" "CollidableInterface")


(JR.classPackage "CollidableBaseBehavior" "org.allbinary.game.collision")

