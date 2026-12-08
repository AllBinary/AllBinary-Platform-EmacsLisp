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

(defclass CategoryLoader (CategoryModifierTree)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote CategoryLoader) (quote (CategoryLoaderInterface )))

    
(defun CategoryLoader.jnew_1 (l_categoryFactoryInterface)
  (let ((this (make-instance 'CategoryLoader)))
    (CategoryLoader.jinit_1 this l_categoryFactoryInterface)
    this))

(defun CategoryLoader.jinit_1 (this l_categoryFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryModifierTree" 1 this l_categoryFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")))))
  this)

    
(unless (fboundp 'jm_getDoc_1) (cl-defgeneric jm_getDoc_1 (this p1)))
(cl-defmethod jm_getDoc_1 ((this CategoryLoader) l_categoryInterface)
  (let (l_rootAbFile l_fileAbPath l_cryptFileReader l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (jm_getPath_1 (jm_getProperties_0 l_categoryInterface) (jm_getHierarchy_0 l_categoryInterface))))
                (progn
                (if (= (jm_getLevel_0 (jm_getHierarchy_0 l_categoryInterface)) 1)
                    (progn
                    (setf l_rootAbFile (AbFile.jm_createAbFileFromAbPath_1 (jm_getRootFilePath_0 l_categoryInterface)))
                    (if (not (jm_isDirectory_0 l_rootAbFile))
                        (progn
                        (jm_mkdirs_0 l_rootAbFile)
                        (if (not (jm_isDirectory_0 l_rootAbFile))
                            (progn
                            (JR.throw (JR.newException "Exception" "Could Not Create Directory"))))
                        (jm_save_1 this l_categoryInterface)))))
                (setf l_fileAbPath (jm_getFilePath_0 l_categoryInterface))
                (setf l_cryptFileReader (CryptFileReader.jnew_2 (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (CategoryData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))
                (setf l_document (DomDocumentHelper.jm_create_1 (jm_get_1 l_cryptFileReader l_fileAbPath)))
                (cl-return-from jreturn l_document))
                (progn
                (JR.throw (JR.newException "Exception" "Null Category"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (condition-case jcaught (progn
                    (jm_log_0 l_categoryInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) "Could Not Log Category" this "getDoc" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "getDoc" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(JR.defmethod jm_get_1 ((this CategoryLoader) l_categoryInterface)
  (JR.overload (list
    (list (lambda ( l_categoryInterface) 
  (let (l_document l_categoryNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (jm_getDoc_1 this l_categoryInterface))
            (setf l_categoryNode (DomSearchHelper.jm_getNode_2 (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_document)))
            (cl-return-from jreturn (jm_addProperties_2 this l_categoryInterface (jm_getChildNodes_0 l_categoryNode)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface"))
    (list (lambda ( l_document) 
  (let (l_categoryNode l_loadedCategoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryNode (DomSearchHelper.jm_getNode_2 (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_document)))
            (setf l_loadedCategoryInterface (jm_getRootInstanceFromNode_1 (JR.lexicalField this 'f_categoryFactoryInterface) l_categoryNode))
            (cl-return-from jreturn (jm_addProperties_2 this l_loadedCategoryInterface (jm_getChildNodes_0 l_categoryNode)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:Document"))) l_categoryInterface))

    
    
(JR.defmethod jm_getAll_1 ((this CategoryLoader) l_categoryInterface)
  (JR.overload (list
    (list (lambda ( l_categoryInterface) 
  (let (l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (jm_getDoc_1 this l_categoryInterface))
            (cl-return-from jreturn (jm_getAll_1 this l_document))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface"))
    (list (lambda ( l_document) 
  (let (l_categoryNode l_loadedCategoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryNode (DomSearchHelper.jm_getNode_2 (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_document)))
            (setf l_loadedCategoryInterface (jm_getRootInstanceFromNode_1 (JR.lexicalField this 'f_categoryFactoryInterface) l_categoryNode))
            (cl-return-from jreturn (jm_addProperties_2 this l_loadedCategoryInterface (jm_getChildNodes_0 l_categoryNode)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:Document"))) l_categoryInterface))

    
    
(unless (fboundp 'jm_getAll_2) (cl-defgeneric jm_getAll_2 (this p1 p2)))
(cl-defmethod jm_getAll_2 ((this CategoryLoader) l_parentCategoryInterface l_categoryNodeList)
  (let (l_categoryNode l_categoryInterface l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_categoryNodeList))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (jm_getLength_0 l_categoryNodeList))
                        (cl-block jcontinue
                    (setf l_categoryNode (jm_item_1 l_categoryNodeList l_index))
                    (if (and (not (null l_categoryNode)) (= (jm_compareTo_1 (jm_getNodeName_0 l_categoryNode) (slot-value (CategoryData.jm_getInstance_0) 'f_NAME)) 0))
                        (progn
                        (setf l_categoryInterface (jm_getInstance_3 (JR.lexicalField this 'f_categoryFactoryInterface) (jm_getRoot_0 (jm_getHierarchy_0 l_parentCategoryInterface)) l_parentCategoryInterface l_categoryNode))
                        (jm_addChild_1 l_parentCategoryInterface l_categoryInterface))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (cl-return-from jreturn l_parentCategoryInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addProperties_2) (cl-defgeneric jm_addProperties_2 (this p1 p2)))
(cl-defmethod jm_addProperties_2 ((this CategoryLoader) l_loadedCategoryInterface l_categoryNodeList)
  (let (l_categoryNode l_categoryPropertiesInterface l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_categoryNodeList))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (jm_getLength_0 l_categoryNodeList))
                        (cl-block jcontinue
                    (setf l_categoryNode (jm_item_1 l_categoryNodeList l_index))
                    (if (and (not (null l_categoryNode)) (= (jm_compareTo_1 (jm_getNodeName_0 l_categoryNode) (slot-value (CategoryData.jm_getInstance_0) 'f_NAME)) 0))
                        (progn
                        (setf l_categoryPropertiesInterface (CategoryProperties.jnew_1 l_categoryNode))
                        (jm_addChildProperty_1 l_loadedCategoryInterface l_categoryPropertiesInterface))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (cl-return-from jreturn l_loadedCategoryInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CategoryLoader" "CategoryModifierTree")
(JR.inheritStatics "CategoryLoader" "CategoryLoaderInterface")


(JR.classPackage "CategoryLoader" "org.allbinary.data.tree.category")

