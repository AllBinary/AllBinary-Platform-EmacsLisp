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
;;;; package org.allbinary.game.displayable.canvas

(defclass CheatGameInputProcessor (PlayerGameInput)
  ((f_PROCESS_GAME :initform nil)
   (f_gameCanvas :initform nil)
   (f_gameKeyFactory :initform nil)))

(defvar CheatGameInputProcessor.jcell_inputProcessor :jnone)
(defun CheatGameInputProcessor.jstatic_inputProcessor ()
  (when (eq CheatGameInputProcessor.jcell_inputProcessor :jnone) (setq CheatGameInputProcessor.jcell_inputProcessor nil) (setq CheatGameInputProcessor.jcell_inputProcessor (SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT)))
  CheatGameInputProcessor.jcell_inputProcessor)
(defun CheatGameInputProcessor.jset_inputProcessor (value) (setq CheatGameInputProcessor.jcell_inputProcessor value))
(gv-define-simple-setter CheatGameInputProcessor.jstatic_inputProcessor CheatGameInputProcessor.jset_inputProcessor)

    
(defun CheatGameInputProcessor.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'CheatGameInputProcessor)))
    (CheatGameInputProcessor.jinit_1 this l_gameCanvas)
    this))

(defun CheatGameInputProcessor.jinit_1 (this l_gameCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
    (setf (slot-value this 'f_PROCESS_GAME) "processGame")
    
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this CheatGameInputProcessor))
  (let (l_gameLayerManager l_list l_size l_anyType l_key l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameLayerManager (jm_getLayerManager_0 (JR.lexicalField this 'f_gameCanvas)))
            (setf l_list (jm_getGameKeyEventList_0 this))
            (setf l_size (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_anyType (aref (slot-value l_list 'f_objectArray) l_index))
                (setf l_key (GameKeyEventUtil.jm_getKey_1 l_anyType))
                (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEVEL_DOWN)))
                    (progn
                    (jm_strafeLeft_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEVEL_UP)))
                    (progn
                    (jm_strafeRight_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))))
                (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEFT)))
                    (progn
                    (jm_left_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_RIGHT)))
                    (progn
                    (jm_right_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_UP)))
                    (progn
                    (jm_up_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_DOWN)))
                    (progn
                    (jm_down_0 (CheatGameInputProcessor.jstatic_inputProcessor))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM1)))
                    (progn
                    (jm_special1_2 (CheatGameInputProcessor.jstatic_inputProcessor) l_gameLayerManager (GameKeyEvent.jstatic_NONE))
                    (cl-return-from jbreak))
                    (if (= l_key (jm_getId_0 (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM3)))
                    (progn
                    (jm_special2_2 (CheatGameInputProcessor.jstatic_inputProcessor) l_gameLayerManager (GameKeyEvent.jstatic_NONE))
                    (cl-return-from jbreak)))))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_clear_0 l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CheatGameInputProcessor" "PlayerGameInput")


(JR.classPackage "CheatGameInputProcessor" "org.allbinary.game.displayable.canvas")

