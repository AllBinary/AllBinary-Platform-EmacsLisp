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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(defclass GenericProfileActions (JObject)
  ((f_logUtil :initform nil)
   (f_commonFileStrings :initform nil)
   (f_name :initform nil)
   (f_genericProfileActionsJPanel :initform nil)
   (f_actionsDefaultListModelHelper :initform nil)
   (f_hashMap :initform nil)))

(JR.registerInterfaces (quote GenericProfileActions) (quote (DomNodeInterface DomDocumentMappingInterface )))

(defvar GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH :jnone)
(defun GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH ()
  (when (eq GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH :jnone) (setq GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH nil) (setq GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "actions/")))
  GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH)
(defun GenericProfileActions.jset_DEFAULT_PROFILE_ACTIONS_PATH (value) (setq GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH value))
(gv-define-simple-setter GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH GenericProfileActions.jset_DEFAULT_PROFILE_ACTIONS_PATH)

    
(defun GenericProfileActions.jnew_2 (l_genericProfileActionsJPanel l_name)
  (let ((this (make-instance 'GenericProfileActions)))
    (GenericProfileActions.jinit_2 this l_genericProfileActionsJPanel l_name)
    this))

(defun GenericProfileActions.jinit_2 (this l_genericProfileActionsJPanel l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonFileStrings) (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_init_1 this l_genericProfileActionsJPanel)
        (jm_load_0 this)))
  this)

    
(defun GenericProfileActions.jnew_3 (l_genericProfileActionsJPanel l_abPath l_name)
  (let ((this (make-instance 'GenericProfileActions)))
    (GenericProfileActions.jinit_3 this l_genericProfileActionsJPanel l_abPath l_name)
    this))

(defun GenericProfileActions.jinit_3 (this l_genericProfileActionsJPanel l_abPath l_name)
  (JR.overload (list
    (list (function GenericProfileActions.jinit_3__1) (list "?" "L:GenericProfileActionsJPanel" "L:AbPath" "S"))
    (list (function GenericProfileActions.jinit_3__2) (list "?" "L:GenericProfileActionsJPanel" "L:FileInputStream" "S"))) this l_genericProfileActionsJPanel l_abPath l_name))

(defun GenericProfileActions.jinit_3__1 (this l_genericProfileActionsJPanel l_abPath l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonFileStrings) (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_init_1 this l_genericProfileActionsJPanel)
        (jm_load_0 this)))
  this)

    
(defun GenericProfileActions.jinit_3__2 (this l_genericProfileActionsJPanel l_fileInputStream l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonFileStrings) (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_init_1 this l_genericProfileActionsJPanel)
        (jm_fileInit_1 this l_fileInputStream)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this GenericProfileActions) l_genericProfileActionsJPanel)
  (let ()
    (cl-block jreturn
        (jm_setGenericProfileActionsJPanel_1 this l_genericProfileActionsJPanel)
        (setf (JR.lexicalField this 'f_actionsDefaultListModelHelper) (DefaultListModelHelper.jnew_0))
        (jm_setHashMap_1 this (HashMap.jnew_0)))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this GenericProfileActions))
  (let (l_idFile l_idOutData)
    (cl-block jreturn
        (setf l_idFile (FileOutputStream.jnew_1 (JR.concat (JR.concat (GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH) (jm_getName_0 this)) (slot-value (JR.lexicalField this 'f_commonFileStrings) 'f__XML))))
        (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
        (jm_writeBytes_1 l_idOutData (XmlDocumentHelper.jm_toString_1 (jm_toXmlDoc_0 this))))))

    
(unless (fboundp 'jm_getFile_1) (cl-defgeneric jm_getFile_1 (this p1)))
(cl-defmethod jm_getFile_1 ((this GenericProfileActions) l_name)
  (let (l_fileName)
    (cl-block jreturn
        (setf l_fileName (JR.concat (JR.concat (GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH) l_name) (slot-value (JR.lexicalField this 'f_commonFileStrings) 'f__XML)))
        (cl-return-from jreturn (File.jnew_1 l_fileName)))))

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this GenericProfileActions))
  (let (l_file l_idFile)
    (cl-block jreturn
        (setf l_file (jm_getFile_1 this (jm_getName_0 this)))
        (if (jm_isFile_0 l_file)
            (progn
            (setf l_idFile (FileInputStream.jnew_1 l_file))
            (jm_fileInit_1 this l_idFile))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No Profile: " (JR.str (jm_getAbsolutePath_0 l_file))) this "Contructor"))))))

    
(unless (fboundp 'jm_fileInit_1) (cl-defgeneric jm_fileInit_1 (this p1)))
(cl-defmethod jm_fileInit_1 ((this GenericProfileActions) l_fileInputStream)
  (let (l_bytes l_length l_data l_endIndex l_document l_nameNodeList l_node l_nodeList l_index)
    (cl-block jreturn
        (setf l_bytes (JR.tagArray "B" (JR.newArray 0 100000)))
        (setf l_length (jm_read_1 l_fileInputStream l_bytes))
        (setf l_data (JR.newString l_bytes))
        (setf l_endIndex (JR.lastIndexOf l_data ?\>))
        (setf l_document (DomDocumentHelper.jm_create_1 (JR.substring l_data 0 (JR.i32 (+ l_endIndex 1)))))
        (setf l_nameNodeList (jm_getElementsByTagName_1 l_document (GenericProfileActionsData.jstatic_NAME)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Profiles Specified: " (JR.str (jm_getLength_0 l_nameNodeList))) this "Contructor")
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nameNodeList))
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nameNodeList l_index))
            (setf l_nodeList (jm_getChildNodes_0 l_node))
            (if (not (null l_nodeList))
                (progn
                (jm_initActions_1 this l_nodeList))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Name Node Node Children"))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Loaded: " (JR.str (jm_size_0 (jm_getHashMap_0 this)))) " Configuration Profile Action(s)") this "Contructor")
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this)))))

    
(unless (fboundp 'jm_initActions_1) (cl-defgeneric jm_initActions_1 (this p1)))
(cl-defmethod jm_initActions_1 ((this GenericProfileActions) l_nodeList)
  (let (l_actionNode l_genericConfigurationProfileAction l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_actionNode (jm_item_1 l_nodeList l_index))
            (if (not (null l_actionNode))
                (progn
                (setf l_genericConfigurationProfileAction (GenericProfileAction.jnew_2 (jm_getGenericProfileActionJPanel_0 (jm_getGenericProfileActionsJPanel_0 this)) l_actionNode))
                (jm_put_2 (jm_getHashMap_0 this) (jm_getName_0 l_genericConfigurationProfileAction) l_genericConfigurationProfileAction)
                (jm_add_1 (jm_getDefaultListModelHelper_0 this) (jm_getName_0 l_genericConfigurationProfileAction)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Node Null"))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getDefaultListModelHelper_0) (cl-defgeneric jm_getDefaultListModelHelper_0 (this)))
(cl-defmethod jm_getDefaultListModelHelper_0 ((this GenericProfileActions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_actionsDefaultListModelHelper)))))

    
(unless (fboundp 'jm_getAction_1) (cl-defgeneric jm_getAction_1 (this p1)))
(cl-defmethod jm_getAction_1 ((this GenericProfileActions) l_string)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (jm_getHashMap_0 this) l_string)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GenericProfileActions) l_name)
  (let (l_genericProfileAction)
    (cl-block jreturn
        (setf l_genericProfileAction (GenericProfileAction.jnew_1 l_name))
        (jm_put_2 (jm_getHashMap_0 this) (jm_getName_0 l_genericProfileAction) l_genericProfileAction)
        (jm_add_1 (jm_getDefaultListModelHelper_0 this) (jm_getName_0 l_genericProfileAction))
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this))
        (jm_save_0 this))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this GenericProfileActions) l_name)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (jm_getHashMap_0 this) l_name)
        (jm_remove_1 (jm_getDefaultListModelHelper_0 this) l_name)
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this))
        (jm_save_0 this))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this GenericProfileActions))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HashMap: " (jm_toString_0 l_hashMap)) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfileActions) l_document)
  (let (l_node l_set l_actionNameArray l_size l_nextActionName l_nextGenericProfileAction l_index)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionsData.jstatic_NAME)))
        (setf l_set (jm_keySet_0 (jm_getHashMap_0 this)))
        (setf l_actionNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_actionNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextActionName (aref l_actionNameArray l_index))
            (setf l_nextGenericProfileAction (jm_getAction_1 this l_nextActionName))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_nextGenericProfileAction l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this GenericProfileActions))
  (let (l_document l_node)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (setf l_node (jm_toXmlNode_1 this l_document))
        (jm_appendChild_1 l_document l_node)
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_getGenericProfileActionsJPanel_0) (cl-defgeneric jm_getGenericProfileActionsJPanel_0 (this)))
(cl-defmethod jm_getGenericProfileActionsJPanel_0 ((this GenericProfileActions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActionsJPanel)))))

    
(unless (fboundp 'jm_setGenericProfileActionsJPanel_1) (cl-defgeneric jm_setGenericProfileActionsJPanel_1 (this p1)))
(cl-defmethod jm_setGenericProfileActionsJPanel_1 ((this GenericProfileActions) l_genericProfileActionsJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionsJPanel) l_genericProfileActionsJPanel))))

    
(unless (fboundp 'jm_getHashMap_0) (cl-defgeneric jm_getHashMap_0 (this)))
(cl-defmethod jm_getHashMap_0 ((this GenericProfileActions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hashMap)))))

    
(unless (fboundp 'jm_setHashMap_1) (cl-defgeneric jm_setHashMap_1 (this p1)))
(cl-defmethod jm_setHashMap_1 ((this GenericProfileActions) l_hashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericProfileActions))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GenericProfileActions) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))
(JR.inheritStatics "GenericProfileActions" "DomNodeInterface")
(JR.inheritStatics "GenericProfileActions" "DomDocumentMappingInterface")


(JR.classPackage "GenericProfileActions" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

