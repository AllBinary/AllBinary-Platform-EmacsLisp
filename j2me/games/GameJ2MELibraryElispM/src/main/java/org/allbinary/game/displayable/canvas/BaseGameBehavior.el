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
;;;; package org.allbinary.game.displayable.canvas

(defclass BaseGameBehavior (DemoGameBehavior)
  ())

(defvar BaseGameBehavior.jcell_instanceC :jnone)
(defun BaseGameBehavior.jstatic_instanceC ()
  (when (eq BaseGameBehavior.jcell_instanceC :jnone) (setq BaseGameBehavior.jcell_instanceC nil) (setq BaseGameBehavior.jcell_instanceC (BaseGameBehavior.jnew_0)))
  BaseGameBehavior.jcell_instanceC)
(defun BaseGameBehavior.jset_instanceC (value) (setq BaseGameBehavior.jcell_instanceC value))
(gv-define-simple-setter BaseGameBehavior.jstatic_instanceC BaseGameBehavior.jset_instanceC)

(defun BaseGameBehavior.jnew_0 ()
  (let ((this (make-instance 'BaseGameBehavior)))
    (BaseGameBehavior.jinit_0 this)
    this))

(defun BaseGameBehavior.jinit_0 (this)
  (JR.superInit "DemoGameBehavior" 0 this)
  this)

    
(defun BaseGameBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BaseGameBehavior.jstatic_instanceC)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BaseGameBehavior))
  (let (l_gameAdState)
    (cl-block jreturn
        (setf l_gameAdState (jm_getCurrentInstance_0 (GameAdStateFactory.jm_getInstance_0)))
        (jm_playingAdState_0 l_gameAdState))))

    
(unless (fboundp 'jm_pause_1) (cl-defgeneric jm_pause_1 (this p1)))
(cl-defmethod jm_pause_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let (l_features l_currentDisplayableFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AS_GAME_THREAD))
            (progn
            (setf l_currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
            (jm_setRunnable_1 l_currentDisplayableFactory (slot-value l_allBinaryGameCanvas 'f_gamePauseRunnable))))))))

    
(unless (fboundp 'jm_unPause_1) (cl-defgeneric jm_unPause_1 (this p1)))
(cl-defmethod jm_unPause_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let (l_currentDisplayableFactory)
    (cl-block jreturn
        (if (jm_isDefault_1 (Features.jm_getInstance_0) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AS_GAME_THREAD))
            (progn
            (setf l_currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
            (jm_setRunnable_1 l_currentDisplayableFactory (slot-value l_allBinaryGameCanvas 'f_gameRunnable))
            (jm_setDisplayable_1 l_currentDisplayableFactory l_allBinaryGameCanvas)))))))

    
(unless (fboundp 'jm_updateTouch_1) (cl-defgeneric jm_updateTouch_1 (this p1)))
(cl-defmethod jm_updateTouch_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateTouch2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_updateScreenButtonPaintable_1) (cl-defgeneric jm_updateScreenButtonPaintable_1 (this p1)))
(cl-defmethod jm_updateScreenButtonPaintable_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateScreenButtonPaintable2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateGameState_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_removeAllGameKeyInputListeners_1) (cl-defgeneric jm_removeAllGameKeyInputListeners_1 (this p1)))
(cl-defmethod jm_removeAllGameKeyInputListeners_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_removeAllGameKeyInputListeners2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_updateEndGameProcessor_1) (cl-defgeneric jm_updateEndGameProcessor_1 (this p1)))
(cl-defmethod jm_updateEndGameProcessor_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateEndGameProcessor2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_buildGame_1) (cl-defgeneric jm_buildGame_1 (this p1)))
(cl-defmethod jm_buildGame_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_buildGame2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_run_1) (cl-defgeneric jm_run_1 (this p1)))
(cl-defmethod jm_run_1 ((this BaseGameBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_run2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_setHighScore_6) (cl-defgeneric jm_setHighScore_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_setHighScore_6 ((this BaseGameBehavior) l_abeClientInformation l_allBinaryGameCanvas l_name l_score l_autoSubmit l_isLast)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setHighScore2_5 l_allBinaryGameCanvas l_abeClientInformation l_name l_score l_autoSubmit l_isLast)))))
(JR.inheritStatics "BaseGameBehavior" "DemoGameBehavior")


(JR.classPackage "BaseGameBehavior" "org.allbinary.game.displayable.canvas")

