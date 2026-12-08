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

(defclass RandomPatrolAI (BasePatrolAI)
  ((f_changedDirection :initform nil)))

    
(defun RandomPatrolAI.jnew_3 (l_hashtable l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'RandomPatrolAI)))
    (RandomPatrolAI.jinit_3 this l_hashtable l_ownerLayerInterface l_gameInput)
    this))

(defun RandomPatrolAI.jinit_3 (this l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasePatrolAI" 3 this l_hashtable l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_changedDirection) t) nil)
        (jm_updateRandomDistance_0 this)))
  this)

    
(unless (fboundp 'jm_updateRandomDistance_0) (cl-defgeneric jm_updateRandomDistance_0 (this)))
(cl-defmethod jm_updateRandomDistance_0 ((this RandomPatrolAI))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentDistance) (jm_getAbsoluteNextInt_1 (MyRandomFactory.jm_getInstance_0) (jm_intValue_0 (JR.lexicalField this 'f_maxDistance)))))))

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this RandomPatrolAI) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasePatrolAI) (function jm_update_0) this)
        (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (JR.lexicalField this 'f_keyDirection))
        (if (JR.lexicalField this 'f_changedDirection)
            (progn
            (JR.superCall (quote BasePatrolAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM1))
            (jm_updateRandomDistance_0 this)
            (setf (JR.lexicalField this 'f_changedDirection) nil))))))

    
(unless (fboundp 'jm_nextDirection_0) (cl-defgeneric jm_nextDirection_0 (this)))
(cl-defmethod jm_nextDirection_0 ((this RandomPatrolAI))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasePatrolAI) (function jm_nextDirection_0) this)
        (setf (JR.lexicalField this 'f_changedDirection) t))))
(JR.inheritStatics "RandomPatrolAI" "BasePatrolAI")


(JR.classPackage "RandomPatrolAI" "org.allbinary.game.ag.ai.scroller")

