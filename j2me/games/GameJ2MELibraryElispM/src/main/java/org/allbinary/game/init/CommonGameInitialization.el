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
;;;; package org.allbinary.game.init

(defclass CommonGameInitialization (BaseGameInitialization)
  ((f_commonStrings :initform nil)))

    
(defun CommonGameInitialization.jnew_2 (l_resourceInitializationArray l_portion)
  (let ((this (make-instance 'CommonGameInitialization)))
    (CommonGameInitialization.jinit_2 this l_resourceInitializationArray l_portion)
    this))

(defun CommonGameInitialization.jinit_2 (this l_resourceInitializationArray l_portion)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseGameInitialization" 2 this l_resourceInitializationArray l_portion)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this CommonGameInitialization) l_abeClientInformation l_commandListener l_level)
  (let (l_resourceLoadingLevelFactory l_progressCanvas)
    (cl-block jreturn
        (JR.superCall (quote BaseGameInitialization) (function jm_init_3) this l_abeClientInformation l_commandListener l_level)
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (if (and (not (jm_isGameInitialized_0 this)) (= l_level (jm_getLevel_0 (slot-value l_resourceLoadingLevelFactory 'f_LOAD_ALL))))
            (progn
            (jm_setGameInitialized_1 this t)
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_init_0 (SmallIntegerSingletonFactory.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas 50 "Integers")
            (jm_init_0 (PointFactory.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas 50 "Points")
            (AngleFactory.jm_getInstance_0)
            (jm_addNormalPortion_2 l_progressCanvas 50 "Angles")
            (jm_initGame_0 this)
            (jm_init_0 (aref (JR.lexicalField this 'f_resourceInitializationArray) (JR.lexicalField this 'f_GAME_RESOURCES)))))
        (JR.superCall (quote BaseGameInitialization) (function jm_resourceInitialization_1) this l_level))))

    
(unless (fboundp 'jm_initGame_0) (cl-defgeneric jm_initGame_0 (this)))
(cl-defmethod jm_initGame_0 ((this CommonGameInitialization))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "CommonGameInitialization" "BaseGameInitialization")


(JR.classPackage "CommonGameInitialization" "org.allbinary.game.init")

