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
;;;; package org.allbinary.game.configuration

(defclass GameDifficultyOptions (CommandForm)
  ((f_meUtil :initform nil)
   (f_list :initform nil)))

    
(defun GameDifficultyOptions.jnew_5 (l_commandListener l_title l_list l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'GameDifficultyOptions)))
    (GameDifficultyOptions.jinit_5 this l_commandListener l_title l_list l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun GameDifficultyOptions.jinit_5 (this l_commandListener l_title l_list l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_gameDifficultyFactory)
    (cl-block jreturn
        (progn (JR.superInit "CommandForm" 4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_meUtil) (MIDPUtil.jm_getInstance_0))
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_list) l_list)
        (jm_update_0 this)
        (jm_initCommands_1 this l_commandListener)
        (setf l_gameDifficultyFactory (GameDifficultyFactory.jm_getInstance_0))
        (jm_setSelectedId_1 this (jm_getLevel_0 l_gameDifficultyFactory))))
  this)

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this GameDifficultyOptions))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CommandForm) (function jm_open_0) this))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this GameDifficultyOptions))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CommandForm) (function jm_close_0) this)
        (jm_save_0 this))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this GameDifficultyOptions))
  (let (l_gameDifficultyFactory)
    (cl-block jreturn
        (setf l_gameDifficultyFactory (GameDifficultyFactory.jm_getInstance_0))
        (jm_setLevel_1 l_gameDifficultyFactory (jm_getSelectedId_0 this)))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameDifficultyOptions) l_cmdListener)
  (let (l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameDifficultyOptions))
  (let ()
    (cl-block jreturn
        (jm_deleteAll_0 this)
        (jm_add_3 this (JR.lexicalField this 'f_list) "Difficulty" (Choice.jstatic_EXCLUSIVE))
        (JR.superCall (quote CommandForm) (function jm_update_0) this))))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this GameDifficultyOptions) l_list l_name l_option)
  (let (l_choiceGroup)
    (cl-block jreturn
        (setf l_choiceGroup (jm_getChoiceGroup_3 this l_list l_name l_option))
        (if (> (jm_size_0 l_list) 0)
            (progn
            (jm_setSelectedIndex_2 l_choiceGroup 0 t)))
        (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this l_choiceGroup))))

    
(unless (fboundp 'jm_getChoiceGroup_3) (cl-defgeneric jm_getChoiceGroup_3 (this p1 p2 p3)))
(cl-defmethod jm_getChoiceGroup_3 ((this GameDifficultyOptions) l_list l_name l_option)
  (let (l_METHOD_NAME l_NAME l_choiceGroup l_size l_anyType l_index)
    (cl-block jreturn
        (setf l_METHOD_NAME "addChoiceGroup")
        (setf l_NAME "Adding Choice: ")
        (setf l_choiceGroup (ChoiceGroup.jnew_4 l_name l_option (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (NullImage.jstatic_NULL_IMAGE_ARRAY)))
        (setf l_size (jm_size_0 l_list))
        (setf l_anyType nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_NAME) (JR.toString l_anyType))) this l_METHOD_NAME)
            (jm_append_2 l_choiceGroup (JR.toString l_anyType) (NullImage.jstatic_NULL_IMAGE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_choiceGroup))))

    
(unless (fboundp 'jm_setSelectedId_1) (cl-defgeneric jm_setSelectedId_1 (this p1)))
(cl-defmethod jm_setSelectedId_1 ((this GameDifficultyOptions) l_id)
  (let (l_choiceGroup)
    (cl-block jreturn
        (setf l_choiceGroup (jm_get_1 this 0))
        (jm_setSelectedIndex_2 l_choiceGroup l_id t))))

    
(unless (fboundp 'jm_getSelectedId_0) (cl-defgeneric jm_getSelectedId_0 (this)))
(cl-defmethod jm_getSelectedId_0 ((this GameDifficultyOptions))
  (let (l_choiceGroup)
    (cl-block jreturn
        (setf l_choiceGroup (jm_get_1 this 0))
        (cl-return-from jreturn (jm_getSelectedIndex_0 l_choiceGroup)))))

    
(unless (fboundp 'jm_getSelectedText_0) (cl-defgeneric jm_getSelectedText_0 (this)))
(cl-defmethod jm_getSelectedText_0 ((this GameDifficultyOptions))
  (let (l_choiceGroup l_value)
    (cl-block jreturn
        (setf l_choiceGroup (jm_get_1 this 0))
        (setf l_value (jm_intValue_0 (jm_getString_1 l_choiceGroup (jm_getSelectedIndex_0 l_choiceGroup))))
        (cl-return-from jreturn l_value))))
(JR.inheritStatics "GameDifficultyOptions" "CommandForm")


(JR.classPackage "GameDifficultyOptions" "org.allbinary.game.configuration")

