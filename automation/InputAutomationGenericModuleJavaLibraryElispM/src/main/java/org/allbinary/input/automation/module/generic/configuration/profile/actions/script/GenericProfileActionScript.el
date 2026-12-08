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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

(defclass GenericProfileActionScript (DefaultMutableTreeNode)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_genericProfileActionJPanel :initform nil)
   (f_profileActionConditionInterfaceVector :initform nil)))

(JR.registerInterfaces (quote GenericProfileActionScript) (quote (ProfileActionScriptNodeInterface )))

(defvar GenericProfileActionScript.jcell_NAME :jnone)
(defun GenericProfileActionScript.jstatic_NAME ()
  (when (eq GenericProfileActionScript.jcell_NAME :jnone) (setq GenericProfileActionScript.jcell_NAME nil) (setq GenericProfileActionScript.jcell_NAME "Root"))
  GenericProfileActionScript.jcell_NAME)
(defun GenericProfileActionScript.jset_NAME (value) (setq GenericProfileActionScript.jcell_NAME value))
(gv-define-simple-setter GenericProfileActionScript.jstatic_NAME GenericProfileActionScript.jset_NAME)

    
(defun GenericProfileActionScript.jnew_2 (l_genericProfileActionJPanel l_node)
  (let ((this (make-instance 'GenericProfileActionScript)))
    (GenericProfileActionScript.jinit_2 this l_genericProfileActionJPanel l_node)
    this))

(defun GenericProfileActionScript.jinit_2 (this l_genericProfileActionJPanel l_node)
  (let (l_actionScriptNode l_nodeList l_actionConditionNode l_index)
    (cl-block jreturn
        (progn (JR.superInit "DefaultMutableTreeNode" 1 this (GenericProfileActionScript.jstatic_NAME))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
     nil)
        (setf (JR.lexicalField this 'f_genericProfileActionJPanel) l_genericProfileActionJPanel)
        (jm_setProfileActionConditionInterfaceVector_1 this (BasicArrayListD.jnew_0))
        (setf l_actionScriptNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionData.jstatic_SCRIPT) (jm_getChildNodes_0 l_node)))
        (if (not (null l_actionScriptNode))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_actionScriptNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_actionConditionNode (jm_item_1 l_nodeList l_index))
                (if (eq (jm_getNodeType_0 l_actionConditionNode) (Node.jstatic_ELEMENT_NODE))
                    (progn
                    (jm_addCondition_1 this (ProfileActionScriptConditionFactory.jm_getInstance_1 l_actionConditionNode)))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (JR.throw (JR.newException "Exception" "Profile Action Script Node Null"))))))
  this)

    
(defun GenericProfileActionScript.jnew_1 (l_genericProfileActionJPanel)
  (let ((this (make-instance 'GenericProfileActionScript)))
    (GenericProfileActionScript.jinit_1 this l_genericProfileActionJPanel)
    this))

(defun GenericProfileActionScript.jinit_1 (this l_genericProfileActionJPanel)
  (JR.superInit "DefaultMutableTreeNode" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionJPanel) l_genericProfileActionJPanel)
        (jm_setProfileActionConditionInterfaceVector_1 this (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_addCondition_1) (cl-defgeneric jm_addCondition_1 (this p1)))
(cl-defmethod jm_addCondition_1 ((this GenericProfileActionScript) l_profileActionScriptNodeInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "addCondition")
        (jm_add_1 (jm_getProfileActionConditionInterfaceVector_0 this) l_profileActionScriptNodeInterface)
        (jm_add_1 this l_profileActionScriptNodeInterface))))

    
(unless (fboundp 'jm_removeCondition_1) (cl-defgeneric jm_removeCondition_1 (this p1)))
(cl-defmethod jm_removeCondition_1 ((this GenericProfileActionScript) l_profileActionScriptNodeInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "removeCondition")
        (jm_remove_1 (jm_getProfileActionConditionInterfaceVector_0 this) l_profileActionScriptNodeInterface)
        (jm_remove_1 this l_profileActionScriptNodeInterface))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this GenericProfileActionScript))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getProfileActionConditionInterfaceVector_0) (cl-defgeneric jm_getProfileActionConditionInterfaceVector_0 (this)))
(cl-defmethod jm_getProfileActionConditionInterfaceVector_0 ((this GenericProfileActionScript))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_profileActionConditionInterfaceVector)))))

    
(unless (fboundp 'jm_setProfileActionConditionInterfaceVector_1) (cl-defgeneric jm_setProfileActionConditionInterfaceVector_1 (this p1)))
(cl-defmethod jm_setProfileActionConditionInterfaceVector_1 ((this GenericProfileActionScript) l_profileActionConditionInterfaceVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_profileActionConditionInterfaceVector) l_profileActionConditionInterfaceVector))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfileActionScript) l_document)
  (let (l_node l_vector l_size l_profileActionConditionInterface l_index)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionData.jstatic_SCRIPT)))
        (setf l_vector (jm_getProfileActionConditionInterfaceVector_0 this))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_profileActionConditionInterface (jm_get_1 l_vector l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_profileActionConditionInterface l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "GenericProfileActionScript" "DefaultMutableTreeNode")
(JR.inheritStatics "GenericProfileActionScript" "ProfileActionScriptNodeInterface")


(JR.classPackage "GenericProfileActionScript" "org.allbinary.input.automation.module.generic.configuration.profile.actions.script")

