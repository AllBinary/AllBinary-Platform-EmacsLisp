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
;;;; package org.allbinary.business.backup

(defclass BlisketBackupFactory (JObject)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_directory :initform nil)))

(defvar BlisketBackupFactory.jcell_instance :jnone)
(defun BlisketBackupFactory.jstatic_instance ()
  (when (eq BlisketBackupFactory.jcell_instance :jnone) (setq BlisketBackupFactory.jcell_instance nil) (setq BlisketBackupFactory.jcell_instance (BlisketBackupFactory.jnew_0)))
  BlisketBackupFactory.jcell_instance)
(defun BlisketBackupFactory.jset_instance (value) (setq BlisketBackupFactory.jcell_instance value))
(gv-define-simple-setter BlisketBackupFactory.jstatic_instance BlisketBackupFactory.jset_instance)

(defun BlisketBackupFactory.jnew_0 ()
  (let ((this (make-instance 'BlisketBackupFactory)))
    (BlisketBackupFactory.jinit_0 this)
    this))

(defun BlisketBackupFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
  this)

    
(defun BlisketBackupFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BlisketBackupFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getFileBasicArrayList_1) (cl-defgeneric jm_getFileBasicArrayList_1 (this p1)))
(cl-defmethod jm_getFileBasicArrayList_1 ((this BlisketBackupFactory) l_pathString)
  (let (l_path l_file)
    (cl-block jreturn
        (setf l_path (AbPath.jnew_2 l_pathString (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_path))
        (cl-return-from jreturn (jm_search_2 (JR.lexicalField this 'f_directory) l_file t)))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this BlisketBackupFactory))
  (let (l_stringBuffer l_backupPath l_path l_fileBasicArrayList)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "backup()")
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH))
            (setf l_backupPath (jm_toString_0 l_stringBuffer))
            (setf l_path (AbPath.jnew_2 l_backupPath (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (setf l_fileBasicArrayList (jm_getFileBasicArrayList_1 this l_backupPath))
            (jm_backup_2 this l_fileBasicArrayList (JR.concat (jm_toFileSystemString_0 l_path) "backup.zip"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backupViews_0) (cl-defgeneric jm_backupViews_0 (this)))
(cl-defmethod jm_backupViews_0 ((this BlisketBackupFactory))
  (let (l_stringBuffer l_backupPath l_path l_fileBasicArrayList l_storeFrontsEntity l_storeFrontNamesBasicArrayList l_size l_nextStore l_viewsPath l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "backupViews()")
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH))
            (setf l_backupPath (jm_toString_0 l_stringBuffer))
            (setf l_path (AbPath.jnew_2 l_backupPath (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (setf l_fileBasicArrayList (BasicArrayListD.jnew_0))
            (setf l_storeFrontsEntity (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)))
            (setf l_storeFrontNamesBasicArrayList (jm_getStoreFrontNames_0 l_storeFrontsEntity))
            (setf l_size (jm_size_0 l_storeFrontNamesBasicArrayList))
            (setf l_nextStore nil)
            (setf l_viewsPath nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextStore (jm_get_1 l_storeFrontNamesBasicArrayList l_index))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
                (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_VIEWS_PATH))
                (jm_append_1 l_stringBuffer l_nextStore)
                (setf l_viewsPath (jm_toString_0 l_stringBuffer))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Backup Store Views: ")
                (jm_append_1 l_stringBuffer l_nextStore)
                (jm_append_1 l_stringBuffer " from: ")
                (jm_append_1 l_stringBuffer l_viewsPath)
                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this "backupViews()")
                (jm_addAllList_1 l_fileBasicArrayList (jm_getFileBasicArrayList_1 this l_viewsPath)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_backup_2 this l_fileBasicArrayList (JR.concat (jm_toFileSystemString_0 l_path) "backupViews.zip"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backupViews()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backupResources_0) (cl-defgeneric jm_backupResources_0 (this)))
(cl-defmethod jm_backupResources_0 ((this BlisketBackupFactory))
  (let (l_stringBuffer l_backupPath l_path l_fileBasicArrayList l_storeFrontsEntity l_storeFrontNamesBasicArrayList l_size l_nextStore l_storeFrontInterface l_resourcesPath l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "backupResources()")
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH))
            (setf l_backupPath (jm_toString_0 l_stringBuffer))
            (setf l_path (AbPath.jnew_2 l_backupPath (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (setf l_fileBasicArrayList (BasicArrayListD.jnew_0))
            (setf l_storeFrontsEntity (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)))
            (setf l_storeFrontNamesBasicArrayList (jm_getStoreFrontNames_0 l_storeFrontsEntity))
            (setf l_size (jm_size_0 l_storeFrontNamesBasicArrayList))
            (setf l_nextStore nil)
            (setf l_storeFrontInterface nil)
            (setf l_resourcesPath nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextStore (jm_get_1 l_storeFrontNamesBasicArrayList l_index))
                (setf l_storeFrontInterface (jm_getStoreFrontInterface_1 l_storeFrontsEntity l_nextStore))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
                (jm_append_1 l_stringBuffer (jm_getCurrentHostNamePath_0 l_storeFrontInterface))
                (jm_append_1 l_stringBuffer (jm_getCategoryPath_0 l_storeFrontInterface))
                (setf l_resourcesPath (jm_toString_0 l_stringBuffer))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Backup Store Resrouces: ")
                (jm_append_1 l_stringBuffer l_nextStore)
                (jm_append_1 l_stringBuffer " from: ")
                (jm_append_1 l_stringBuffer l_resourcesPath)
                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this "backupResources()")
                (jm_addAllList_1 l_fileBasicArrayList (jm_getFileBasicArrayList_1 this l_resourcesPath)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_backup_2 this l_fileBasicArrayList (JR.concat (jm_toFileSystemString_0 l_path) "backupResources.zip"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backupResources()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backupJsps_0) (cl-defgeneric jm_backupJsps_0 (this)))
(cl-defmethod jm_backupJsps_0 ((this BlisketBackupFactory))
  (let (l_stringBuffer l_backupPath l_path l_fileBasicArrayList l_storeFrontsEntity l_storeFrontNamesBasicArrayList l_size l_nextStore l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "backupJsps()")
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
            (jm_append_1 l_stringBuffer (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_BACKUP_PATH))
            (setf l_backupPath (jm_toString_0 l_stringBuffer))
            (setf l_path (AbPath.jnew_2 l_backupPath (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))
            (setf l_fileBasicArrayList (BasicArrayListD.jnew_0))
            (setf l_storeFrontsEntity (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)))
            (setf l_storeFrontNamesBasicArrayList (jm_getStoreFrontNames_0 l_storeFrontsEntity))
            (setf l_size (jm_size_0 l_storeFrontNamesBasicArrayList))
            (setf l_nextStore nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextStore (jm_get_1 l_storeFrontNamesBasicArrayList l_index))
                (PreLogUtil.jm_put_3 (JR.concat "Backup Store Jsps: " l_nextStore) this "backupJsps()")
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
                (jm_append_1 l_stringBuffer l_nextStore)
                (jm_addAllList_1 l_fileBasicArrayList (jm_getFileBasicArrayList_1 this (jm_toString_0 l_stringBuffer))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_backup_2 this l_fileBasicArrayList (JR.concat (jm_toFileSystemString_0 l_path) "backupJsps.zip"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backupJsps()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backup_2) (cl-defgeneric jm_backup_2 (this p1 p2)))
(cl-defmethod jm_backup_2 ((this BlisketBackupFactory) l_fileBasicArrayList l_zipFile)
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer "ZipFile: ")
            (jm_append_1 l_stringBuffer l_zipFile)
            (jm_append_1 l_stringBuffer " BasicArrayList: ")
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_fileBasicArrayList))
            (PreLogUtil.jm_put_3 (JR.concat "Creating Backup Zip File: " (jm_toString_0 l_stringBuffer)) this "backup()")
            (jm_create_2 (ZipFileUtil.jm_getInstance_0) l_zipFile l_fileBasicArrayList)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Created Backup Zip File" this "backup()")) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "BlisketBackupFactory" "org.allbinary.business.backup")

