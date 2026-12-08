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

(defclass CategoryModifierTree (CategoryPrivateTree)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_directory :initform nil)))

(JR.registerInterfaces (quote CategoryModifierTree) (quote (CategoryModifierTreeInterface )))

    
(defun CategoryModifierTree.jnew_1 (l_categoryFactoryInterface)
  (let ((this (make-instance 'CategoryModifierTree)))
    (CategoryModifierTree.jinit_1 this l_categoryFactoryInterface)
    this))

(defun CategoryModifierTree.jinit_1 (this l_categoryFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryPrivateTree" 1 this l_categoryFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")))))
  this)

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this CategoryModifierTree) l_parentCategoryInterface l_newChildCategoryInterface)
  (let (l_directoryToBeCreatedAbPath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Inserting" this "insert()")))
            (if (jm_booleanValue_0 (jm_isValid_0 l_parentCategoryInterface))
                (progn
                (jm_addChild_1 l_parentCategoryInterface l_newChildCategoryInterface)
                (setf l_directoryToBeCreatedAbPath (AbPath.jnew_2 (JR.concat (JR.toString (jm_getRootFilePath_0 l_newChildCategoryInterface)) (JR.toString (jm_getPath_0 l_newChildCategoryInterface))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
                (jm_create_1 (JR.lexicalField this 'f_directory) l_directoryToBeCreatedAbPath)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Saving" this "insert()")))
                (jm_save_1 this l_parentCategoryInterface)
                (jm_save_1 this l_newChildCategoryInterface))
                (progn
                (JR.throw (JR.newException "Exception" "Will Not Add Null Category"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "insert" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this CategoryModifierTree) l_parentCategoryInterface l_existingChildCategoryInterface)
  (let (l_directoryToBeDeletedAbPath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_booleanValue_0 (jm_isValid_0 l_parentCategoryInterface))
                (progn
                (jm_addChild_1 l_parentCategoryInterface l_existingChildCategoryInterface)
                (setf l_directoryToBeDeletedAbPath (AbPath.jnew_2 (JR.concat (JR.toString (jm_getRootFilePath_0 l_existingChildCategoryInterface)) (JR.toString (jm_getPath_0 l_existingChildCategoryInterface))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
                (jm_delete_1 this l_existingChildCategoryInterface)
                (jm_removeChild_1 l_parentCategoryInterface l_existingChildCategoryInterface)
                (jm_save_1 this l_parentCategoryInterface)
                (jm_remove_1 (JR.lexicalField this 'f_directory) l_directoryToBeDeletedAbPath))
                (progn
                (JR.throw (JR.newException "Exception" "Will Not Add Null Category"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_delete) l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CategoryModifierTree" "CategoryPrivateTree")
(JR.inheritStatics "CategoryModifierTree" "CategoryModifierTreeInterface")


(JR.classPackage "CategoryModifierTree" "org.allbinary.data.tree.category")

