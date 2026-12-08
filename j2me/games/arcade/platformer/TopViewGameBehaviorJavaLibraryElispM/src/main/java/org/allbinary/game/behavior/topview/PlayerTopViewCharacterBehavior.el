;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(defclass PlayerTopViewCharacterBehavior (TopViewCharacterBehavior)
  ((f_logUtil :initform nil)))

(defun PlayerTopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'PlayerTopViewCharacterBehavior)))
    (PlayerTopViewCharacterBehavior.jinit_0 this)
    this))

(defun PlayerTopViewCharacterBehavior.jinit_0 (this)
  (JR.superInit "TopViewCharacterBehavior" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_terrainEvent_6) (cl-defgeneric jm_terrainEvent_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_terrainEvent_6 ((this PlayerTopViewCharacterBehavior) l_layer l_direction l_x l_y l_geographicMapInterfaceArray l_geographicMapCellPosition)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer))) (and l_direction (with-no-warnings (cl-next-method-p)) (cl-find-class 'Direction) (not (JR.instanceOf l_direction 'Direction))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getNextInstance_1 (TrackingEventCircularStaticPool.jm_getInstance_0) l_layer))))))

    
(unless (fboundp 'jm_terrainMove_4) (cl-defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_terrainMove_4 ((this PlayerTopViewCharacterBehavior) l_layer l_geographicMapInterfaceArray l_x l_y)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_basicGeographicMapUtil)
    (cl-block jreturn
        (setf l_basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (jm_setPosition_3 l_basicGeographicMapUtil l_geographicMapInterfaceArray l_x l_y)))))

    
(unless (fboundp 'jm_moveIfOnScreen_3) (cl-defgeneric jm_moveIfOnScreen_3 (this p1 p2 p3)))
(cl-defmethod jm_moveIfOnScreen_3 ((this PlayerTopViewCharacterBehavior) l_layer l_ax l_ay)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isTiledLayerMoveable_3) (cl-defgeneric jm_isTiledLayerMoveable_3 (this p1 p2 p3)))
(cl-defmethod jm_isTiledLayerMoveable_3 ((this PlayerTopViewCharacterBehavior) l_terrainTiledLayer l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (and (or (< (JR.i32 (+ (jm_getXP_0 l_terrainTiledLayer) (jm_getLastWidth_0 (DisplayInfoSingleton.jm_getInstance_0)))) (jm_getWidth_0 l_terrainTiledLayer)) (< l_x 0)) (or (> (jm_getXP_0 l_terrainTiledLayer) 0) (> l_x 0)))))))
(JR.inheritStatics "PlayerTopViewCharacterBehavior" "TopViewCharacterBehavior")


(JR.classPackage "PlayerTopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

