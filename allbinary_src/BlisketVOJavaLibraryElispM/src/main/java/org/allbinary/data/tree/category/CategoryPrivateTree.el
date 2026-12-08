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
;;;; package org.allbinary.data.tree.category

(defclass CategoryPrivateTree (JObject)
  ((f_logUtil :initform nil)
   (f_categoryFactoryInterface :initform nil)))

    
(defun CategoryPrivateTree.jnew_1 (l_categoryFactoryInterface)
  (let ((this (make-instance 'CategoryPrivateTree)))
    (CategoryPrivateTree.jinit_1 this l_categoryFactoryInterface)
    this))

(defun CategoryPrivateTree.jinit_1 (this l_categoryFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")))
        (setf (JR.lexicalField this 'f_categoryFactoryInterface) l_categoryFactoryInterface)))
  this)

    
(unless (fboundp 'jm_save_1) (cl-defgeneric jm_save_1 (this p1)))
(cl-defmethod jm_save_1 ((this CategoryPrivateTree) l_categoryInterface)
  (let (l_document l_cryptFileWriter)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Saving Category File: " (JR.str (jm_getFilePath_0 l_categoryInterface))) this "save()")))
        (setf l_document (jm_toXmlDoc_0 (CategoryComponent.jnew_1 l_categoryInterface)))
        (setf l_cryptFileWriter (CryptFileWriter.jnew_2 (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (CategoryData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))
        (jm_write_2 l_cryptFileWriter (jm_getFilePath_0 l_categoryInterface) l_document)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "end" this "save()"))))))

    
(unless (fboundp 'jm_delete_1) (cl-defgeneric jm_delete_1 (this p1)))
(cl-defmethod jm_delete_1 ((this CategoryPrivateTree) l_categoryInterface)
  (let (l_categoryFile)
    (cl-block jreturn
        (if (jm_isLeaf_0 l_categoryInterface)
            (progn
            (setf l_categoryFile (AbFile.jm_createAbFileFromAbPath_1 (jm_getFilePath_0 l_categoryInterface)))
            (if (jm_delete_0 l_categoryFile)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Removed: " (JR.str (jm_getFilePath_0 l_categoryInterface))) this "delete(CategoryInterface)"))))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Not a leaf unable to remove" this "delete(CategoryInterface)"))))))))


(JR.classPackage "CategoryPrivateTree" "org.allbinary.data.tree.category")

