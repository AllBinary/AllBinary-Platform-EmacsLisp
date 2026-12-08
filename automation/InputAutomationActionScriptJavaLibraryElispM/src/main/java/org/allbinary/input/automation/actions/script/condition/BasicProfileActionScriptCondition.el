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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass BasicProfileActionScriptCondition (ProfileActionScriptItem)
  ((f_logUtil :initform nil)
   (f_profileActionProcessorInterfaceVector :initform nil)
   (f_profileActionConditionInterfaceVector :initform nil)))

(JR.registerInterfaces (quote BasicProfileActionScriptCondition) (quote (ProfileActionScriptConditionInterface )))

    
(defun BasicProfileActionScriptCondition.jnew_2 (l_label l_node)
  (let ((this (make-instance 'BasicProfileActionScriptCondition)))
    (BasicProfileActionScriptCondition.jinit_2 this l_label l_node)
    this))

(defun BasicProfileActionScriptCondition.jinit_2 (this l_label l_node)
  (let (l_nodeList l_actionItemNode l_index)
    (cl-block jreturn
        (progn (JR.superInit "ProfileActionScriptItem" 2 this l_label l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_init_0 this)
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_actionItemNode (jm_item_1 l_nodeList l_index))
            (if (eq (jm_getNodeType_0 l_actionItemNode) (Node.jstatic_ELEMENT_NODE))
                (progn
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_actionItemNode) (GenericProfileActionScriptConditionData.jstatic_NAME)) 0)
                    (progn
                    (jm_addCondition_1 this (ProfileActionScriptConditionFactory.jm_getInstance_1 l_actionItemNode)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_actionItemNode) (GenericProfileActionScriptInputData.jstatic_NAME)) 0)
                    (progn
                    (jm_addProcessor_1 this (ProfileActionScriptInputFactory.jm_getInstance_1 l_actionItemNode)))
                    (if (= (jm_compareTo_1 (jm_getNodeName_0 l_actionItemNode) (GenericProfileActionScriptOutputData.jstatic_NAME)) 0)
                    (progn
                    (jm_addProcessor_1 this (ProfileActionScriptOutputFactory.jm_getInstance_1 l_actionItemNode)))))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_addProcessorNodes_1) (cl-defgeneric jm_addProcessorNodes_1 (this p1)))
(cl-defmethod jm_addProcessorNodes_1 ((this BasicProfileActionScriptCondition) l_node)
  (let (l_nodeList l_processorActionItemNode l_index)
    (cl-block jreturn
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_processorActionItemNode (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_processorActionItemNode) (GenericProfileActionScriptInputData.jstatic_NAME)) 0)
                (progn
                (jm_addProcessor_1 this (ProfileActionScriptInputFactory.jm_getInstance_1 l_processorActionItemNode)))
                (if (= (jm_compareTo_1 (jm_getNodeName_0 l_processorActionItemNode) (GenericProfileActionScriptOutputData.jstatic_NAME)) 0)
                (progn
                (jm_addProcessor_1 this (ProfileActionScriptOutputFactory.jm_getInstance_1 l_processorActionItemNode))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(defun BasicProfileActionScriptCondition.jnew_1 (l_label)
  (let ((this (make-instance 'BasicProfileActionScriptCondition)))
    (BasicProfileActionScriptCondition.jinit_1 this l_label)
    this))

(defun BasicProfileActionScriptCondition.jinit_1 (this l_label)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProfileActionScriptItem" 1 this l_label)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BasicProfileActionScriptCondition))
  (let ()
    (cl-block jreturn
        (jm_setProfileActionProcessorInterfaceVector_1 this (BasicArrayListD.jnew_0))
        (jm_setProfileActionConditionInterfaceVector_1 this (BasicArrayListD.jnew_0))
        (jm_add_1 (jm_getJPopupMenu_0 this) (jm_getConditionJPopupMenu_0 this))
        (jm_add_1 (jm_getJPopupMenu_0 this) (jm_getInputJPopupMenu_0 this))
        (jm_add_1 (jm_getJPopupMenu_0 this) (jm_getOutputJPopupMenu_0 this)))))

    
(unless (fboundp 'jm_getConditionJPopupMenu_0) (cl-defgeneric jm_getConditionJPopupMenu_0 (this)))
(cl-defmethod jm_getConditionJPopupMenu_0 ((this BasicProfileActionScriptCondition))
  (let (l_jMenu l_jMenuItemColorAt l_jMenuItemAlways l_jMenuItemTimeInterval)
    (cl-block jreturn
        (setf l_jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_CONDITION)))
        (setf l_jMenuItemColorAt (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_COLOR_AT)))
        (setf l_jMenuItemAlways (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_ALWAYS)))
        (setf l_jMenuItemTimeInterval (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL)))
        (jm_addActionListener_1 l_jMenuItemColorAt this)
        (jm_addActionListener_1 l_jMenuItemAlways this)
        (jm_addActionListener_1 l_jMenuItemTimeInterval this)
        (jm_add_1 l_jMenu l_jMenuItemColorAt)
        (jm_add_1 l_jMenu l_jMenuItemAlways)
        (jm_add_1 l_jMenu l_jMenuItemTimeInterval)
        (cl-return-from jreturn l_jMenu))))

    
(unless (fboundp 'jm_getInputJPopupMenu_0) (cl-defgeneric jm_getInputJPopupMenu_0 (this)))
(cl-defmethod jm_getInputJPopupMenu_0 ((this BasicProfileActionScriptCondition))
  (let (l_jMenu l_jMenuItemKey l_jMenuItemMouse l_jMenuItemJoystick)
    (cl-block jreturn
        (setf l_jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_INPUT)))
        (setf l_jMenuItemKey (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_KEY_INPUT)))
        (setf l_jMenuItemMouse (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT)))
        (setf l_jMenuItemJoystick (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_JOYSTICK_INPUT)))
        (jm_addActionListener_1 l_jMenuItemKey this)
        (jm_addActionListener_1 l_jMenuItemMouse this)
        (jm_addActionListener_1 l_jMenuItemJoystick this)
        (jm_add_1 l_jMenu l_jMenuItemKey)
        (jm_add_1 l_jMenu l_jMenuItemMouse)
        (jm_add_1 l_jMenu l_jMenuItemJoystick)
        (cl-return-from jreturn l_jMenu))))

    
(unless (fboundp 'jm_getOutputJPopupMenu_0) (cl-defgeneric jm_getOutputJPopupMenu_0 (this)))
(cl-defmethod jm_getOutputJPopupMenu_0 ((this BasicProfileActionScriptCondition))
  (let (l_jMenu l_jMenuItemImage)
    (cl-block jreturn
        (setf l_jMenu (JMenu.jnew_1 (ProfileActionScriptItem.jstatic_NEW_OUTPUT)))
        (setf l_jMenuItemImage (JMenuItem.jnew_1 (ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT)))
        (jm_addActionListener_1 l_jMenuItemImage this)
        (jm_add_1 l_jMenu l_jMenuItemImage)
        (cl-return-from jreturn l_jMenu))))

    
(unless (fboundp 'jm_addProcessor_1) (cl-defgeneric jm_addProcessor_1 (this p1)))
(cl-defmethod jm_addProcessor_1 ((this BasicProfileActionScriptCondition) l_profileActionProcessorInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "addInput")
        (jm_add_1 (jm_getProfileActionProcessorInterfaceVector_0 this) l_profileActionProcessorInterface)
        (jm_add_1 this l_profileActionProcessorInterface))))

    
(unless (fboundp 'jm_removeProcessor_1) (cl-defgeneric jm_removeProcessor_1 (this p1)))
(cl-defmethod jm_removeProcessor_1 ((this BasicProfileActionScriptCondition) l_profileActionProcessorInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "removeInput")
        (jm_remove_1 (jm_getProfileActionProcessorInterfaceVector_0 this) l_profileActionProcessorInterface)
        (jm_remove_1 this l_profileActionProcessorInterface))))

    
(unless (fboundp 'jm_removeCondition_1) (cl-defgeneric jm_removeCondition_1 (this p1)))
(cl-defmethod jm_removeCondition_1 ((this BasicProfileActionScriptCondition) l_profileActionScriptNodeInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "removeCondition")
        (jm_remove_1 (jm_getProfileActionConditionInterfaceVector_0 this) l_profileActionScriptNodeInterface)
        (jm_remove_1 this l_profileActionScriptNodeInterface))))

    
(unless (fboundp 'jm_addCondition_1) (cl-defgeneric jm_addCondition_1 (this p1)))
(cl-defmethod jm_addCondition_1 ((this BasicProfileActionScriptCondition) l_profileActionScriptNodeInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "addCondition")
        (jm_add_1 (jm_getProfileActionConditionInterfaceVector_0 this) l_profileActionScriptNodeInterface)
        (jm_add_1 this l_profileActionScriptNodeInterface))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicProfileActionScriptCondition) l_document)
  (let (l_node l_profileActionConditionInterfaceVector l_size l_profileActionConditionInterface l_index l_profileActionProcessorInterfaceVector l_size2 l_profileActionProcessorInterface)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionScriptConditionData.jstatic_NAME)))
        (setf l_profileActionConditionInterfaceVector (jm_getProfileActionConditionInterfaceVector_0 this))
        (setf l_size (jm_size_0 l_profileActionConditionInterfaceVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_profileActionConditionInterface (jm_get_1 l_profileActionConditionInterfaceVector l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_profileActionConditionInterface l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_profileActionProcessorInterfaceVector (jm_getProfileActionProcessorInterfaceVector_0 this))
        (setf l_size2 (jm_size_0 l_profileActionProcessorInterfaceVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_profileActionProcessorInterface (jm_get_1 l_profileActionProcessorInterfaceVector l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_profileActionProcessorInterface l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getProfileActionConditionInterfaceVector_0) (cl-defgeneric jm_getProfileActionConditionInterfaceVector_0 (this)))
(cl-defmethod jm_getProfileActionConditionInterfaceVector_0 ((this BasicProfileActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_profileActionConditionInterfaceVector)))))

    
(unless (fboundp 'jm_setProfileActionConditionInterfaceVector_1) (cl-defgeneric jm_setProfileActionConditionInterfaceVector_1 (this p1)))
(cl-defmethod jm_setProfileActionConditionInterfaceVector_1 ((this BasicProfileActionScriptCondition) l_profileActionConditionInterfaceVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_profileActionConditionInterfaceVector) l_profileActionConditionInterfaceVector))))

    
(unless (fboundp 'jm_actionPerformed_1) (cl-defgeneric jm_actionPerformed_1 (this p1)))
(cl-defmethod jm_actionPerformed_1 ((this BasicProfileActionScriptCondition) l_actionEvent)
  (let (l_profileActionScriptNodeInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.superCall (quote ProfileActionScriptItem) (function jm_actionPerformed_1) this l_actionEvent)
            (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_DELETE)) 0)
                (progn
                (if (JR.instanceOf (jm_getParent_0 this) 'ProfileActionScriptNodeInterface)
                    (progn
                    (setf l_profileActionScriptNodeInterface (jm_getParent_0 this))
                    (jm_removeCondition_1 l_profileActionScriptNodeInterface this)
                    (jm_updateJTree_0 (jm_getJTreeInterface_0 (JTreeInterfaceFactory.jm_getInstance_0))))))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_COLOR_AT)) 0)
                (progn
                (jm_addCondition_1 this (ColorAtActionScriptCondition.jnew_0))
                (jm_updateTree_0 this))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_ALWAYS)) 0)
                (progn
                (jm_addCondition_1 this (AlwaysActionScriptCondition.jnew_0))
                (jm_updateTree_0 this))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_TIME_INTERVAL)) 0)
                (progn
                (jm_addCondition_1 this (TimeIntervalActionScriptCondition.jnew_0))
                (jm_updateTree_0 this))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_KEY_INPUT)) 0)
                (progn
                (jm_addProcessor_1 this (KeyboardActionScriptInput.jnew_0))
                (jm_updateTree_0 this))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_MOUSE_INPUT)) 0)
                (progn
                (jm_addProcessor_1 this (MouseActionScriptInput.jnew_0))
                (jm_updateTree_0 this))
                (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_NEW_IMAGE_OUTPUT)) 0)
                (progn
                (jm_addProcessor_1 this (ImageActionScriptOutput.jnew_0))
                (jm_updateTree_0 this)))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Error" this "actionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getProfileActionProcessorInterfaceVector_0) (cl-defgeneric jm_getProfileActionProcessorInterfaceVector_0 (this)))
(cl-defmethod jm_getProfileActionProcessorInterfaceVector_0 ((this BasicProfileActionScriptCondition))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_profileActionProcessorInterfaceVector)))))

    
(unless (fboundp 'jm_setProfileActionProcessorInterfaceVector_1) (cl-defgeneric jm_setProfileActionProcessorInterfaceVector_1 (this p1)))
(cl-defmethod jm_setProfileActionProcessorInterfaceVector_1 ((this BasicProfileActionScriptCondition) l_profileActionProcessorInterfaceVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_profileActionProcessorInterfaceVector) l_profileActionProcessorInterfaceVector))))

    
(unless (fboundp 'jm_updateTree_0) (cl-defgeneric jm_updateTree_0 (this)))
(cl-defmethod jm_updateTree_0 ((this BasicProfileActionScriptCondition))
  (let (l_treePath)
    (cl-block jreturn
        (jm_updateJTree_0 (jm_getJTreeInterface_0 (JTreeInterfaceFactory.jm_getInstance_0)))
        (setf l_treePath (TreePath.jnew_1 this))
        (jm_expandPath_1 (jm_getActionScriptJTree_0 (jm_getJTreeInterface_0 (JTreeInterfaceFactory.jm_getInstance_0))) l_treePath))))

    
(unless (fboundp 'jm_shouldProcess_1) (cl-defgeneric jm_shouldProcess_1 (this p1)))
(cl-defmethod jm_shouldProcess_1 ((this BasicProfileActionScriptCondition) l_frame)
  (let (l_profileActionConditionInterfaceVector l_size l_profileActionScriptConditionInterface l_index)
    (cl-block jreturn
        (setf l_profileActionConditionInterfaceVector (jm_getProfileActionConditionInterfaceVector_0 this))
        (setf l_size (jm_size_0 l_profileActionConditionInterfaceVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_profileActionScriptConditionInterface (jm_get_1 l_profileActionConditionInterfaceVector l_index))
            (if (not (jm_shouldProcess_1 l_profileActionScriptConditionInterface l_frame))
                (progn
                (cl-return-from jreturn nil))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BasicProfileActionScriptCondition) l_frame)
  (if (or (and l_frame (with-no-warnings (cl-next-method-p)) (cl-find-class 'Long) (not (JR.instanceOf l_frame 'Long)))) (cl-call-next-method)
  (let (l_profileActionProcessorInterfaceVector l_size l_profileActionScriptProcessorInterface l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Start - Processing ") (jm_size_0 (jm_getProfileActionProcessorInterfaceVector_0 this))) " inputs")) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf l_profileActionProcessorInterfaceVector (jm_getProfileActionProcessorInterfaceVector_0 this))
        (setf l_size (jm_size_0 l_profileActionProcessorInterfaceVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_profileActionScriptProcessorInterface (jm_get_1 l_profileActionProcessorInterfaceVector l_index))
            (jm_process_1 l_profileActionScriptProcessorInterface l_frame))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "BasicProfileActionScriptCondition" "ProfileActionScriptItem")
(JR.inheritStatics "BasicProfileActionScriptCondition" "ProfileActionScriptConditionInterface")


(JR.classPackage "BasicProfileActionScriptCondition" "org.allbinary.input.automation.actions.script.condition")

