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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass GenericProfiles (JObject)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)
   (f_profilesDefaultListModelHelper :initform nil)
   (f_fileName :initform nil)))

(JR.registerInterfaces (quote GenericProfiles) (quote (DomNodeInterface DomDocumentMappingInterface )))

(defvar GenericProfiles.jcell_DEFAULT_PROFILES_PATH :jnone)
(defun GenericProfiles.jstatic_DEFAULT_PROFILES_PATH ()
  (when (eq GenericProfiles.jcell_DEFAULT_PROFILES_PATH :jnone) (setq GenericProfiles.jcell_DEFAULT_PROFILES_PATH nil) (setq GenericProfiles.jcell_DEFAULT_PROFILES_PATH "./modules/configs/profiles/"))
  GenericProfiles.jcell_DEFAULT_PROFILES_PATH)
(defun GenericProfiles.jset_DEFAULT_PROFILES_PATH (value) (setq GenericProfiles.jcell_DEFAULT_PROFILES_PATH value))
(gv-define-simple-setter GenericProfiles.jstatic_DEFAULT_PROFILES_PATH GenericProfiles.jset_DEFAULT_PROFILES_PATH)

(defvar GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH :jnone)
(defun GenericProfiles.jstatic_DEFAULT_PROFILE_ACTIONS_PATH ()
  (when (eq GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH :jnone) (setq GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH nil) (setq GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "actions/")))
  GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH)
(defun GenericProfiles.jset_DEFAULT_PROFILE_ACTIONS_PATH (value) (setq GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH value))
(gv-define-simple-setter GenericProfiles.jstatic_DEFAULT_PROFILE_ACTIONS_PATH GenericProfiles.jset_DEFAULT_PROFILE_ACTIONS_PATH)

(defvar GenericProfiles.jcell_DEFAULT_FILE :jnone)
(defun GenericProfiles.jstatic_DEFAULT_FILE ()
  (when (eq GenericProfiles.jcell_DEFAULT_FILE :jnone) (setq GenericProfiles.jcell_DEFAULT_FILE nil) (setq GenericProfiles.jcell_DEFAULT_FILE (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "profiles.xml")))
  GenericProfiles.jcell_DEFAULT_FILE)
(defun GenericProfiles.jset_DEFAULT_FILE (value) (setq GenericProfiles.jcell_DEFAULT_FILE value))
(gv-define-simple-setter GenericProfiles.jstatic_DEFAULT_FILE GenericProfiles.jset_DEFAULT_FILE)

    
(defun GenericProfiles.jnew_1 (l_fileName)
  (let ((this (make-instance 'GenericProfiles)))
    (GenericProfiles.jinit_1 this l_fileName)
    this))

(defun GenericProfiles.jinit_1 (this l_fileName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_bytes l_idFile l_length l_data l_endIndex l_document l_nodeList)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileName) l_fileName)
        (setf (JR.lexicalField this 'f_profilesDefaultListModelHelper) (DefaultListModelHelper.jnew_0))
        (setf (JR.lexicalField this 'f_hashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (if (jm_isFile_0 (File.jnew_1 l_fileName))
            (progn
            (setf l_bytes (JR.tagArray "B" (JR.newArray 0 100000)))
            (setf l_idFile (FileInputStream.jnew_1 l_fileName))
            (setf l_length (jm_read_1 l_idFile l_bytes))
            (setf l_data (JR.newString l_bytes))
            (setf l_endIndex (JR.lastIndexOf l_data ?\>))
            (setf l_document (DomDocumentHelper.jm_create_1 (JR.substring l_data 0 (JR.i32 (+ l_endIndex 1)))))
            (setf l_nodeList (jm_getElementsByTagName_1 l_document (GenericProfilesData.jstatic_NAME)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Profiles Specified: " (JR.str (jm_getLength_0 l_nodeList))) this "Contructor")
            (if (not (null l_nodeList))
                (progn
                (jm_initProfiles_1 this (jm_item_1 l_nodeList 0)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Name Node Node Children")))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Loaded: " (JR.str (jm_size_0 (JR.lexicalField this 'f_hashMap)))) " Configuration Profile Actions") this "Contructor"))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "No Generic Profile: " l_fileName) this "Contructor")))
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this))))
  this)

    
(unless (fboundp 'jm_initProfiles_1) (cl-defgeneric jm_initProfiles_1 (this p1)))
(cl-defmethod jm_initProfiles_1 ((this GenericProfiles) l_node)
  (let (l_nodeList l_profileNameNode l_genericProfile l_index)
    (cl-block jreturn
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_profileNameNode (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_profileNameNode) (GenericProfileData.jstatic_NAME)) 0)
                (progn
                (setf l_genericProfile (GenericProfile.jnew_1 l_profileNameNode))
                (jm_put_2 (JR.lexicalField this 'f_hashMap) (jm_getName_0 l_genericProfile) l_genericProfile)
                (jm_add_1 (jm_getDefaultListModelHelper_0 this) (jm_getName_0 l_genericProfile)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getDefaultListModelHelper_0) (cl-defgeneric jm_getDefaultListModelHelper_0 (this)))
(cl-defmethod jm_getDefaultListModelHelper_0 ((this GenericProfiles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_profilesDefaultListModelHelper)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this GenericProfiles) l_name)
  (let (l_genericProfile l_commonStrings)
    (cl-block jreturn
        (setf l_genericProfile (jm_get_1 (JR.lexicalField this 'f_hashMap) l_name))
        (if (null l_genericProfile)
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "No Generic Profile Named: " l_name) " availability was: ") (JR.str (JR.lexicalField this 'f_hashMap))) this (slot-value l_commonStrings 'f_GET))))
        (cl-return-from jreturn l_genericProfile))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GenericProfiles) l_name)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashMap) l_name (GenericProfile.jnew_1 l_name))
        (jm_add_1 (jm_getDefaultListModelHelper_0 this) l_name)
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this))
        (jm_save_0 this))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this GenericProfiles) l_name)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_hashMap) l_name)
        (jm_remove_1 (jm_getDefaultListModelHelper_0 this) l_name)
        (jm_initDefaultModelList_0 (jm_getDefaultListModelHelper_0 this))
        (jm_save_0 this))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfiles) l_document)
  (let (l_node l_set l_nameArray l_size l_genericProfile l_index)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfilesData.jstatic_NAME)))
        (setf l_set (jm_keySet_0 (JR.lexicalField this 'f_hashMap)))
        (setf l_nameArray (jm_toArray_0 l_set))
        (setf l_size (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_genericProfile (jm_get_1 (JR.lexicalField this 'f_hashMap) (aref l_nameArray l_index)))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_genericProfile l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this GenericProfiles))
  (let (l_document l_node)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (setf l_node (jm_toXmlNode_1 this l_document))
        (jm_appendChild_1 l_document l_node)
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this GenericProfiles))
  (let (l_idFile l_idOutData l_documentString)
    (cl-block jreturn
        (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
        (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
        (setf l_documentString (XmlDocumentHelper.jm_toString_1 (jm_toXmlDoc_0 this)))
        (jm_writeBytes_1 l_idOutData l_documentString))))
(JR.inheritStatics "GenericProfiles" "DomNodeInterface")
(JR.inheritStatics "GenericProfiles" "DomDocumentMappingInterface")


(JR.classPackage "GenericProfiles" "org.allbinary.input.automation.module.generic.configuration.profile")

