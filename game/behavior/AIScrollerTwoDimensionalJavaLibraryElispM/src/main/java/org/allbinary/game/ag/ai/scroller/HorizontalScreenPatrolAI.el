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

(defclass HorizontalScreenPatrolAI (BasicAI)
  ((f_keyDirection :initform 0)
   (f_displayInfoSingleton :initform nil)
   (f_firingX :initform 0)
   (f_firedIndex :initform 0)
   (f_MAX_FIRE :initform 0)
   (f_timeDelayHelper :initform nil)
   (f_secondaryPlayerQueue :initform nil)
   (f_sound :initform nil)))

(defvar HorizontalScreenPatrolAI.jcell_SOUND :jnone)
(defun HorizontalScreenPatrolAI.jstatic_SOUND ()
  (when (eq HorizontalScreenPatrolAI.jcell_SOUND :jnone) (setq HorizontalScreenPatrolAI.jcell_SOUND nil) (setq HorizontalScreenPatrolAI.jcell_SOUND (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 433)))
  HorizontalScreenPatrolAI.jcell_SOUND)
(defun HorizontalScreenPatrolAI.jset_SOUND (value) (setq HorizontalScreenPatrolAI.jcell_SOUND value))
(gv-define-simple-setter HorizontalScreenPatrolAI.jstatic_SOUND HorizontalScreenPatrolAI.jset_SOUND)

    
(defun HorizontalScreenPatrolAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'HorizontalScreenPatrolAI)))
    (HorizontalScreenPatrolAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun HorizontalScreenPatrolAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_keyDirection) (Canvas.jstatic_LEFT))
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_firingX) (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)))
    (setf (slot-value this 'f_firedIndex) 0)
    (setf (slot-value this 'f_MAX_FIRE) 28)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 240))
    (setf (slot-value this 'f_secondaryPlayerQueue) (SecondaryPlayerQueueFactory.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_sound) (jm_get_1 l_hashtable (HorizontalScreenPatrolAI.jstatic_SOUND)))
        (if (null (JR.lexicalField this 'f_sound))
            (progn
            (JR.throw (JR.newException "Exception" "No Sound Provided!!"))))))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this HorizontalScreenPatrolAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_layerInterface l_currentOwnerLayerX l_y l_gameLayerManager l_FIRE)
    (cl-block jreturn
        (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (JR.lexicalField this 'f_keyDirection))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
            (progn
            (setf l_layerInterface (jm_getOwnerLayerInterface_0 this))
            (setf l_currentOwnerLayerX (jm_getXP_0 l_layerInterface))
            (if (< l_currentOwnerLayerX (JR.i32 (- (jm_getWidth_0 l_layerInterface))))
                (progn
                (setf l_y (jm_getAbsoluteNextIntAllowZero_1 (MyRandomFactory.jm_getInstance_0) 50))
                (jm_setPosition_3 l_layerInterface (JR.i32 (+ (JR.i32 (+ (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (jm_getWidth_0 l_layerInterface))) 50)) l_y (jm_getZP_0 l_layerInterface))
                (setf (JR.lexicalField this 'f_firedIndex) 0)
                (setf (JR.lexicalField this 'f_firingX) (JR.i32 (+ (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (jm_getNextInt_1 (MyRandomFactory.jm_getInstance_0) (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfoSingleton))))))
                (jm_add_1 (JR.lexicalField this 'f_secondaryPlayerQueue) (JR.lexicalField this 'f_sound))))
            (if (and (< l_currentOwnerLayerX (JR.lexicalField this 'f_firingX)) (> l_currentOwnerLayerX (JR.i32 (- (jm_getWidth_0 l_layerInterface)))))
                (progn
                (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1))
                (setf l_gameLayerManager l_allBinaryLayerManager)
                (setf l_FIRE (ash (JR.i32 (+ (jm_getCurrentLevel_0 (jm_getGameInfo_0 l_gameLayerManager)) 12)) (- (logand 2 31))))
                (if (> l_FIRE (JR.lexicalField this 'f_MAX_FIRE))
                    (progn
                    (setf l_FIRE (JR.lexicalField this 'f_MAX_FIRE))))
                (if (> (JR.lexicalField this 'f_firedIndex) l_FIRE)
                    (progn
                    (setf (JR.lexicalField this 'f_firedIndex) 0)
                    (setf (JR.lexicalField this 'f_firingX) (Integer.jstatic_MIN_VALUE))))
                (setf (JR.lexicalField this 'f_firedIndex) (JR.i32 (+ (JR.lexicalField this 'f_firedIndex) 1)))))))))))

    
(unless (fboundp 'jm_nextDirection_0) (cl-defgeneric jm_nextDirection_0 (this)))
(cl-defmethod jm_nextDirection_0 ((this HorizontalScreenPatrolAI))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "HorizontalScreenPatrolAI" "BasicAI")


(JR.classPackage "HorizontalScreenPatrolAI" "org.allbinary.game.ag.ai.scroller")

