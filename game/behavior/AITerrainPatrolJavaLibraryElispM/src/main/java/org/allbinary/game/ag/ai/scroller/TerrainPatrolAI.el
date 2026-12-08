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
;;;; package org.allbinary.game.ag.ai.scroller

(defclass TerrainPatrolAI (PacePatrolAI)
  ((f_terrainEventListener :initform nil)
   (f_DOWN :initform nil)
   (f_CLIFF :initform nil)))

    
(defun TerrainPatrolAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'TerrainPatrolAI)))
    (TerrainPatrolAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun TerrainPatrolAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PacePatrolAI" 3 this l_hashtable l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_terrainEventListener) (TerrainEventListener.jnew_0))
    (setf (slot-value this 'f_DOWN) (slot-value (AngleFactory.jm_getInstance_0) 'f_DOWN))
    (setf (slot-value this 'f_CLIFF) (BasicTerrainInfo.jnew_1 (JR.lexicalField this 'f_DOWN))) nil)
        (jm_addListener_1 (TerrainEventHandler.jm_getInstance_1 l_ownerLayerInterface) (JR.lexicalField this 'f_terrainEventListener))
        (jm_onTerrainEvent_1 (JR.lexicalField this 'f_terrainEventListener) (jm_getNext_1 (TerrainEventCircularStaticPool.jm_getInstance_0) (JR.lexicalField this 'f_CLIFF)))))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TerrainPatrolAI))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote PacePatrolAI) (function jm_update_0) this)
        (jm_changeDirectionIfCliffReached_0 this))))

    
(unless (fboundp 'jm_changeDirectionIfCliffReached_0) (cl-defgeneric jm_changeDirectionIfCliffReached_0 (this)))
(cl-defmethod jm_changeDirectionIfCliffReached_0 ((this TerrainPatrolAI))
  (let (l_list l_size l_terrainEvent l_basicTerrainInfo l_angle l_index)
    (cl-block jreturn
        (setf l_list (jm_getList_0 (JR.lexicalField this 'f_terrainEventListener)))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_terrainEvent (jm_removeAt_1 l_list l_index))
            (setf l_basicTerrainInfo (jm_getBasicTerrainInfo_0 l_terrainEvent))
            (setf l_angle (jm_getAngle_0 l_basicTerrainInfo))
            (if (eq l_angle (JR.lexicalField this 'f_DOWN))
                (progn
                (jm_nextDirection_0 this)
                (if (not (JR.lexicalField this 'f_isFollowLimitedByTerrain))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Following Limited" this "onTerrainEvent")
                    (setf (JR.lexicalField this 'f_isFollowLimitedByTerrain) t))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "TerrainPatrolAI" "PacePatrolAI")


(JR.classPackage "TerrainPatrolAI" "org.allbinary.game.ag.ai.scroller")

