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
;;;; package org.allbinary.game.score.displayable

(defclass HighScoreUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_highScoresFactoryInterface :initform nil)
   (f_highScoresArray :initform nil)
   (f_highScore :initform nil)
   (f_abeClientInformation :initform nil)
   (f_gameInfo :initform nil)
   (f_highScoresHelper :initform nil)
   (f_firstTime :initform nil)))

(JR.registerInterfaces (quote HighScoreUtil) (quote (HighScoresResultsListener )))

(defvar HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND :jnone)
(defun HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND ()
  (when (eq HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND :jnone) (setq HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND nil) (setq HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND (Command.jnew_4 "Submit" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND)
(defun HighScoreUtil.jset_SUBMIT_TEXTBOX_COMMAND (value) (setq HighScoreUtil.jcell_SUBMIT_TEXTBOX_COMMAND value))
(gv-define-simple-setter HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND HighScoreUtil.jset_SUBMIT_TEXTBOX_COMMAND)

    
(defun HighScoreUtil.jnew_7 (l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore)
  (let ((this (make-instance 'HighScoreUtil)))
    (HighScoreUtil.jinit_7 this l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore)
    this))

(defun HighScoreUtil.jinit_7 (this l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    (setf (slot-value this 'f_firstTime) t)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoresFactoryInterface) l_highScoresFactoryInterface)
        (setf (JR.lexicalField this 'f_highScoresHelper) l_highScoresHelper)
        (setf (JR.lexicalField this 'f_highScoresArray) (jm_getHighScoresArray_0 (JR.lexicalField this 'f_highScoresHelper)))
        (setf (JR.lexicalField this 'f_highScore) l_highScore)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo)))
  this)

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoreUtil) l_highScoresArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoresArray) l_highScoresArray)
        (setf (JR.lexicalField this 'f_firstTime) nil)
        (jm_saveHighScore_0 this))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this HighScoreUtil) l_name)
  (let ()
    (cl-block jreturn
        (jm_save_3 (HighScoreNamePersistanceSingleton.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_gameInfo) l_name)
        (jm_setName_1 (JR.lexicalField this 'f_highScore) l_name))))

    
(unless (fboundp 'jm_saveHighScore_0) (cl-defgeneric jm_saveHighScore_0 (this)))
(cl-defmethod jm_saveHighScore_0 ((this HighScoreUtil))
  (let (l_size l_highScores l_highScoresAsString l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_highScore)))) this "saveHighScore")
        (setf l_size (length (JR.lexicalField this 'f_highScoresArray)))
        (if (and (JR.lexicalField this 'f_firstTime) (= l_size 0))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Games canvas did not give us any HighScores" this "saveHighScore")
            (jm_fetchHighScores_2 (JR.lexicalField this 'f_highScoresFactoryInterface) (JR.lexicalField this 'f_gameInfo) this)
            (cl-return-from jreturn)))
        (setf l_highScores nil)
        (setf l_highScoresAsString nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_highScores (aref (JR.lexicalField this 'f_highScoresArray) l_index))
            (jm_addHighScore_1 l_highScores (JR.lexicalField this 'f_highScore))
            (setf l_highScoresAsString (jm_toString_0 l_highScores))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Added/Adding Score: ") l_highScoresAsString)) this "saveHighScore"))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setHighScoresArray_1 (JR.lexicalField this 'f_highScoresHelper) (JR.lexicalField this 'f_highScoresArray)))))

    
(unless (fboundp 'jm_submit_1) (cl-defgeneric jm_submit_1 (this p1)))
(cl-defmethod jm_submit_1 ((this HighScoreUtil) l_myCanvas)
  (let (l_commandListener)
    (cl-block jreturn
        (setf l_commandListener (jm_getCustomCommandListener_0 l_myCanvas))
        (jm_commandAction_2 l_commandListener (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND) l_myCanvas))))
(JR.inheritStatics "HighScoreUtil" "HighScoresResultsListener")


(JR.classPackage "HighScoreUtil" "org.allbinary.game.score.displayable")

