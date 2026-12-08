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

(defclass DemoGameBehavior (JObject)
  ((f_logUtil :initform nil)))

(defvar DemoGameBehavior.jcell_instance :jnone)
(defun DemoGameBehavior.jstatic_instance ()
  (when (eq DemoGameBehavior.jcell_instance :jnone) (setq DemoGameBehavior.jcell_instance nil) (setq DemoGameBehavior.jcell_instance (DemoGameBehavior.jnew_0)))
  DemoGameBehavior.jcell_instance)
(defun DemoGameBehavior.jset_instance (value) (setq DemoGameBehavior.jcell_instance value))
(gv-define-simple-setter DemoGameBehavior.jstatic_instance DemoGameBehavior.jset_instance)

(defun DemoGameBehavior.jnew_0 ()
  (let ((this (make-instance 'DemoGameBehavior)))
    (DemoGameBehavior.jinit_0 this)
    this))

(defun DemoGameBehavior.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun DemoGameBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DemoGameBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this DemoGameBehavior))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pause_1) (cl-defgeneric jm_pause_1 (this p1)))
(cl-defmethod jm_pause_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_unPause_1) (cl-defgeneric jm_unPause_1 (this p1)))
(cl-defmethod jm_unPause_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateTouch_1) (cl-defgeneric jm_updateTouch_1 (this p1)))
(cl-defmethod jm_updateTouch_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateScreenButtonPaintable_1) (cl-defgeneric jm_updateScreenButtonPaintable_1 (this p1)))
(cl-defmethod jm_updateScreenButtonPaintable_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn
        (jm_setTouchPaintableP_1 l_allBinaryGameCanvas (NullPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeAllGameKeyInputListeners_1) (cl-defgeneric jm_removeAllGameKeyInputListeners_1 (this p1)))
(cl-defmethod jm_removeAllGameKeyInputListeners_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateEndGameProcessor_1) (cl-defgeneric jm_updateEndGameProcessor_1 (this p1)))
(cl-defmethod jm_updateEndGameProcessor_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildGame_1) (cl-defgeneric jm_buildGame_1 (this p1)))
(cl-defmethod jm_buildGame_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_1) (cl-defgeneric jm_run_1 (this p1)))
(cl-defmethod jm_run_1 ((this DemoGameBehavior) l_allBinaryGameCanvas)
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.toString (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)) this (slot-value l_commonStrings 'f_RUN)))))

    
(unless (fboundp 'jm_setHighScore_6) (cl-defgeneric jm_setHighScore_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_setHighScore_6 ((this DemoGameBehavior) l_abeClientInformation l_allBinaryGameCanvas l_name l_score l_autoSubmit l_isLast)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "DemoGameBehavior" "org.allbinary.game.displayable.canvas")

