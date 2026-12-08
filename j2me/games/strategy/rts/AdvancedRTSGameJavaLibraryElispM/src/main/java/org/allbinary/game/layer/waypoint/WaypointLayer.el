;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointLayer (AdvancedRTSGameLayer)
  ())

    
(defun WaypointLayer.jnew_10 (l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ((this (make-instance 'WaypointLayer)))
    (WaypointLayer.jinit_10 this l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
    this))

(defun WaypointLayer.jinit_10 (this l_remoteInfo l_parentLayer l_groupInterface l_rootName l_name l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this l_remoteInfo l_parentLayer (AdvancedRTSProperties.jm_createProperties_0) l_groupInterface l_rootName l_name (Health.jnew_1 1000) (NullRTSFormInputFactory.jm_getInstance_0) l_animationInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y (TileLayerPositionIntoViewPosition.jnew_0)) nil)
        (jm_setCollidableInferface_1 this (CollidableWaypointBehavior.jnew_1 t))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) (Waypoint.jnew_2 this (AttackSound.jm_getInstance_0)))
        (jm_setAnimationInterface_1 this (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface))))
  this)

    
(unless (fboundp 'jm_construct_1) (cl-defgeneric jm_construct_1 (this p1)))
(cl-defmethod jm_construct_1 ((this WaypointLayer) l_rtsPlayerLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_percentCompleteP) 100)
        (jm_initVisibility_1 this l_rtsPlayerLayerInterface))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this WaypointLayer) l_graphics)
  (let ()
    (cl-block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_paint_1) this l_graphics))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this WaypointLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_nextFrame_0 (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processTick" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this WaypointLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this WaypointLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this WaypointLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeLayer_1 (WaypointCellPositionHistory.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this WaypointLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointLayer.jm_getStaticType_0)))))

    
(defun WaypointLayer.jm_getStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 4))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (cl-defgeneric jm_isSelfUpgradeable_0 (this)))
(cl-defmethod jm_isSelfUpgradeable_0 ((this WaypointLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "WaypointLayer" "AdvancedRTSGameLayer")


(JR.classPackage "WaypointLayer" "org.allbinary.game.layer.waypoint")

