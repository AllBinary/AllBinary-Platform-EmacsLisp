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

(defclass LoadGameForm (CommandForm)
  ((f_meUtil :initform nil)
   (f_areChoices :initform nil)))

    
(defun LoadGameForm.jnew_4 (l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'LoadGameForm)))
    (LoadGameForm.jinit_4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun LoadGameForm.jinit_4 (this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CommandForm" 4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_meUtil) (MIDPUtil.jm_getInstance_0))
     nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_update_0 this)
        (jm_initCommands_1 this l_commandListener)))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this LoadGameForm) l_cmdListener)
  (let (l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_LOAD_FILE))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_DELETE_FILE))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this LoadGameForm))
  (let (l_list)
    (cl-block jreturn
        (setf l_list (jm_getIds_0 (GamePersistanceSingleton.jm_getInstance_0)))
        (jm_deleteAll_0 this)
        (if (> (jm_size_0 l_list) 0)
            (progn
            (jm_add_3 this l_list "Select A Saved Game" (Choice.jstatic_EXCLUSIVE))
            (setf (JR.lexicalField this 'f_areChoices) t))
            (progn
            (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this (StringItem.jnew_3 "No Saved Games" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (LcduiItem.jstatic_PLAIN)))
            (setf (JR.lexicalField this 'f_areChoices) nil)))
        (JR.superCall (quote CommandForm) (function jm_update_0) this))))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this LoadGameForm) l_list l_name l_option)
  (let (l_choiceGroup)
    (cl-block jreturn
        (setf l_choiceGroup (jm_getChoiceGroup_3 this l_list l_name l_option))
        (if (> (jm_size_0 l_list) 0)
            (progn
            (jm_setSelectedIndex_2 l_choiceGroup 0 t)))
        (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this l_choiceGroup))))

    
(unless (fboundp 'jm_getChoiceGroup_3) (cl-defgeneric jm_getChoiceGroup_3 (this p1 p2 p3)))
(cl-defmethod jm_getChoiceGroup_3 ((this LoadGameForm) l_list l_name l_option)
  (let (l_METHOD_NAME l_ADDING_CHOICE l_choiceGroup l_size l_anyType l_index)
    (cl-block jreturn
        (setf l_METHOD_NAME "getChoiceGroup")
        (setf l_ADDING_CHOICE "Adding Choice: ")
        (setf l_choiceGroup (ChoiceGroup.jnew_4 l_name l_option (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)) (NullImage.jstatic_NULL_IMAGE_ARRAY)))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (aref (slot-value l_list 'f_objectArray) l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_ADDING_CHOICE) (JR.toString l_anyType))) this l_METHOD_NAME)
            (jm_append_2 l_choiceGroup (JR.toString l_anyType) (NullImage.jstatic_NULL_IMAGE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_choiceGroup))))

    
(unless (fboundp 'jm_getSelectedId_0) (cl-defgeneric jm_getSelectedId_0 (this)))
(cl-defmethod jm_getSelectedId_0 ((this LoadGameForm))
  (let (l_choiceGroup)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_areChoices)
            (progn
            (setf l_choiceGroup (jm_get_1 this 0))
            (cl-return-from jreturn (jm_getSelectedIndex_0 l_choiceGroup)))
            (progn
            (cl-return-from jreturn (JR.i32 (- 1))))))))

    
(unless (fboundp 'jm_getSelectedText_0) (cl-defgeneric jm_getSelectedText_0 (this)))
(cl-defmethod jm_getSelectedText_0 ((this LoadGameForm))
  (let (l_choiceGroup l_value)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_areChoices)
            (progn
            (setf l_choiceGroup (jm_get_1 this 0))
            (setf l_value (jm_intValue_0 (jm_getString_1 l_choiceGroup (jm_getSelectedIndex_0 l_choiceGroup))))
            (cl-return-from jreturn l_value))
            (progn
            (cl-return-from jreturn (JR.i32 (- 1))))))))
(JR.inheritStatics "LoadGameForm" "CommandForm")


(JR.classPackage "LoadGameForm" "org.allbinary.game.configuration")

