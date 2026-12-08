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

(defclass FlockingAI (BasicAI)
  ((f_allowedDistance :initform 0)))

    
(defun FlockingAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'FlockingAI)))
    (FlockingAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun FlockingAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_allowedDistance)
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
     nil)
        (setf l_allowedDistance (jm_get_1 l_hashtable (BasePatrolAI.jstatic_MAX_DISTANCE)))
        (setf (JR.lexicalField this 'f_allowedDistance) (jm_intValue_0 l_allowedDistance))))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this FlockingAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_maxDistance l_farAllbinaryLayer l_groupLayerManagerListener l_list l_size l_allBinaryLayer l_ownerLayerInterface l_distance l_index)
    (cl-block jreturn
        (setf l_maxDistance 0)
        (setf l_farAllbinaryLayer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
        (setf l_groupLayerManagerListener (GroupLayerManagerListener.jm_getInstance_0))
        (setf l_list (jm_getList_1 l_groupLayerManagerListener (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_ENEMY)))
        (setf l_size (jm_size_0 l_list))
        (setf l_allBinaryLayer nil)
        (setf l_ownerLayerInterface nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_allBinaryLayer (jm_get_1 l_list l_index))
            (if (/= (jm_getType_0 l_allBinaryLayer) (WeaponLayer.jm_getStaticType_0))
                (progn
                (setf l_distance (jm_getXYDistance_1 this l_allBinaryLayer))
                (if (> l_distance l_maxDistance)
                    (progn
                    (setf l_maxDistance l_distance)
                    (setf l_farAllbinaryLayer l_allBinaryLayer)
                    (if (> l_distance (JR.lexicalField this 'f_allowedDistance))
                        (progn
                        (cl-return-from jbreak))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (> l_maxDistance (JR.lexicalField this 'f_allowedDistance))
            (progn
            (if (not (eq l_farAllbinaryLayer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))
                (progn
                (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
                (if (< (jm_getXP_0 l_farAllbinaryLayer) (jm_getXP_0 l_ownerLayerInterface))
                    (progn
                    (jm_processKeyAI_1 this (Canvas.jstatic_LEFT)))
                    (if (> (jm_getXP_0 l_farAllbinaryLayer) (jm_getXP_0 l_ownerLayerInterface))
                    (progn
                    (jm_processKeyAI_1 this (Canvas.jstatic_RIGHT)))
                    (if (> (jm_getYP_0 l_farAllbinaryLayer) (jm_getYP_0 l_ownerLayerInterface))
                    (progn
                    (jm_processKeyAI_1 this (Canvas.jstatic_UP)))
                    (if (< (jm_getYP_0 l_farAllbinaryLayer) (jm_getYP_0 l_ownerLayerInterface))
                    (progn
                    (jm_processKeyAI_1 this (Canvas.jstatic_DOWN)))))))))))))))

    
(unless (fboundp 'jm_getXYDistance_1) (cl-defgeneric jm_getXYDistance_1 (this p1)))
(cl-defmethod jm_getXYDistance_1 ((this FlockingAI) l_allBinaryLayer)
  (let (l_ownerLayerInterface l_xTotalDistance l_yTotalDistance l_mathUtil l_totalDistance)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_xTotalDistance (JR.i32 (- (JR.i32 (+ (jm_getXP_0 l_allBinaryLayer) (jm_getHalfWidth_0 l_allBinaryLayer))) (JR.i32 (+ (jm_getXP_0 l_ownerLayerInterface) (jm_getHalfWidth_0 l_ownerLayerInterface))))))
        (setf l_yTotalDistance (JR.i32 (- (JR.i32 (+ (jm_getYP_0 l_allBinaryLayer) (jm_getHalfHeight_0 l_allBinaryLayer))) (JR.i32 (+ (jm_getYP_0 l_ownerLayerInterface) (jm_getHalfHeight_0 l_ownerLayerInterface))))))
        (setf l_mathUtil (MathUtil.jm_getInstance_0))
        (setf l_totalDistance (JR.i32 (+ (jm_abs_1 l_mathUtil l_xTotalDistance) (jm_abs_1 l_mathUtil l_yTotalDistance))))
        (cl-return-from jreturn l_totalDistance))))
(JR.inheritStatics "FlockingAI" "BasicAI")


(JR.classPackage "FlockingAI" "org.allbinary.game.ag.ai.scroller")

