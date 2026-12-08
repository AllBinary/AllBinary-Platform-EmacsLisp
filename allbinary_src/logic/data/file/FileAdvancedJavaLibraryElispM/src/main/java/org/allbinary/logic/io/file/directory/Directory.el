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
;;;; package org.allbinary.logic.io.file.directory

(defclass Directory (JObject)
  ())

(defvar Directory.jcell_instance :jnone)
(defun Directory.jstatic_instance ()
  (when (eq Directory.jcell_instance :jnone) (setq Directory.jcell_instance nil) (setq Directory.jcell_instance (Directory.jnew_0)))
  Directory.jcell_instance)
(defun Directory.jset_instance (value) (setq Directory.jcell_instance value))
(gv-define-simple-setter Directory.jstatic_instance Directory.jset_instance)

    
(defun Directory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Directory.jstatic_instance)))))

    
(defun Directory.jnew_0 ()
  (let ((this (make-instance 'Directory)))
    (Directory.jinit_0 this)
    this))

(defun Directory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_create_1 ((this Directory) l_directoryAbPath)
  (JR.overload (list
    (list (lambda ( l_directoryAbPath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_create_1 this (jm_toFileSystemString_0 l_directoryAbPath)))))) (list "L:AbPath"))
    (list (lambda ( l_directory) 
  (let (l_directoryFile)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_directoryFile (jm_getInstance_1 (FileFactory.jm_getInstance_0) l_directory))
            (if (not (jm_isDirectory_0 l_directoryFile))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat "Creating Directories: " l_directory) this "create")
                (if (not (jm_mkdirs_0 l_directoryFile))
                    (progn
                    (cl-return-from jreturn nil)))))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (JR.concat "Error Creating Directories: " l_directory) this "create" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S"))) l_directoryAbPath))

    
(JR.defmethod jm_remove_1 ((this Directory) l_existingDirectoryAbPath)
  (JR.overload (list
    (list (lambda ( l_existingDirectoryAbPath) 
  (let ()
    (cl-block jreturn
        (jm_remove_1 this (jm_toFileSystemString_0 l_existingDirectoryAbPath))))) (list "L:AbPath"))
    (list (lambda ( l_existingDirectory) 
  (let (l_existingDirectoryFile)
    (cl-block jreturn
        (setf l_existingDirectoryFile (jm_getInstance_1 (FileFactory.jm_getInstance_0) l_existingDirectory))
        (if (jm_isDirectory_0 l_existingDirectoryFile)
            (progn
            (if (> (length (jm_list_0 l_existingDirectoryFile)) 0)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat (JR.concat "Did not remove category: " l_existingDirectory) " because files exist"))))
                (if (jm_delete_0 l_existingDirectoryFile)
                (progn
                (PreLogUtil.jm_put_3 (JR.concat "Successfully Removed: " l_existingDirectory) "Directory" "remove")))))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Category Directory Is Missing:" l_existingDirectory)))))))) (list "S"))) l_existingDirectoryAbPath))

    
    
    
(JR.defmethod jm_search_2 ((this Directory) l_fileFilter l_file)
  (JR.overload (list
    (list (lambda ( l_fileFilter l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 this l_fileFilter l_file nil))))) (list "L:FileFilter" "L:AbFile"))
    (list (lambda ( l_file l_isRecursiveSearch) 
  (let (l_fileList l_recursiveFileList l_fileArray l_files l_index)
    (cl-block jreturn
        (setf l_fileList (BasicArrayListD.jnew_0))
        (setf l_recursiveFileList nil)
        (if (jm_isDirectory_0 l_file)
            (progn
            (setf l_fileArray (jm_listFiles_0 l_file))
            (if (null l_fileArray)
                (progn
                (cl-return-from jreturn l_fileList)))
            (setf l_files (FileWrapperUtil.jm_wrapFiles_1 l_fileArray))
            (if (null l_files)
                (progn
                (cl-return-from jreturn l_fileList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_files))
                    (cl-block jcontinue
                (jm_add_1 l_fileList (aref l_files l_index))
                (if l_isRecursiveSearch
                    (progn
                    (setf l_recursiveFileList (jm_search_2 this (aref l_files l_index) l_isRecursiveSearch))
                    (jm_addAllList_1 l_fileList l_recursiveFileList))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_fileList)))) (list "L:AbFile" "Z"))
    (list (lambda ( l_searchValue l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 this l_searchValue l_file nil))))) (list "S" "L:AbFile"))
    (list (lambda ( l_level l_file) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_3 this l_level l_file nil))))) (list "I" "L:AbFile"))) l_fileFilter l_file))

    
(JR.defmethod jm_search_3 ((this Directory) l_fileFilter l_file l_isRecursiveSearch)
  (JR.overload (list
    (list (lambda ( l_fileFilter l_file l_isRecursiveSearch) 
  (let (l_fileList l_recursiveFileList l_fileArray l_files l_size l_index)
    (cl-block jreturn
        (setf l_fileList (BasicArrayListD.jnew_0))
        (setf l_recursiveFileList nil)
        (if (jm_isDirectory_0 l_file)
            (progn
            (setf l_fileArray (jm_listFilesFileFilter_1 l_file l_fileFilter))
            (if (null l_fileArray)
                (progn
                (cl-return-from jreturn l_fileList)))
            (setf l_files (FileWrapperUtil.jm_wrapFiles_1 l_fileArray))
            (if (null l_files)
                (progn
                (cl-return-from jreturn l_fileList)))
            (setf l_size (length l_files))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_add_1 l_fileList (aref l_files l_index))
                (if l_isRecursiveSearch
                    (progn
                    (setf l_recursiveFileList (jm_search_3 this l_fileFilter (aref l_files l_index) l_isRecursiveSearch))
                    (jm_addAllList_1 l_fileList l_recursiveFileList))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_fileList)))) (list "L:FileFilter" "L:AbFile" "Z"))
    (list (lambda ( l_searchValue l_file l_isRecursiveSearch) 
  (let (l_fileList l_recursiveFileList l_fileArray l_files l_index)
    (cl-block jreturn
        (setf l_fileList (BasicArrayListD.jnew_0))
        (setf l_recursiveFileList nil)
        (if (jm_isDirectory_0 l_file)
            (progn
            (setf l_fileArray (jm_listFiles_0 l_file))
            (if (null l_fileArray)
                (progn
                (cl-return-from jreturn l_fileList)))
            (setf l_files (FileWrapperUtil.jm_wrapFiles_1 l_fileArray))
            (if (null l_files)
                (progn
                (cl-return-from jreturn l_fileList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_files))
                    (cl-block jcontinue
                (if (>= (jm_indexOf_1 (jm_getPath_0 (aref l_files l_index)) l_searchValue) 0)
                    (progn
                    (jm_add_1 l_fileList (aref l_files l_index))))
                (if l_isRecursiveSearch
                    (progn
                    (setf l_recursiveFileList (jm_search_3 this l_searchValue (aref l_files l_index) l_isRecursiveSearch))
                    (jm_addAllList_1 l_fileList l_recursiveFileList))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_fileList)))) (list "S" "L:AbFile" "Z"))
    (list (lambda ( l_level l_file l_isRecursiveSearch) 
  (let (l_fileList l_recursiveFileList l_fileArray l_files l_index)
    (cl-block jreturn
        (setf l_fileList (BasicArrayListD.jnew_0))
        (setf l_recursiveFileList nil)
        (if (jm_isDirectory_0 l_file)
            (progn
            (setf l_fileArray (jm_listFiles_0 l_file))
            (if (null l_fileArray)
                (progn
                (cl-return-from jreturn l_fileList)))
            (setf l_files (FileWrapperUtil.jm_wrapFiles_1 l_fileArray))
            (if (null l_files)
                (progn
                (cl-return-from jreturn l_fileList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_files))
                    (cl-block jcontinue
                (jm_add_1 l_fileList (aref l_files l_index))
                (if (<= l_level 0)
                    (progn
                    (cl-return-from jreturn l_fileList)))
                (setf l_recursiveFileList (jm_search_3 this (JR.i32 (- l_level 1)) (aref l_files l_index) l_isRecursiveSearch))
                (jm_addAllList_1 l_fileList l_recursiveFileList))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_fileList)))) (list "I" "L:AbFile" "Z"))) l_fileFilter l_file l_isRecursiveSearch))

    
(unless (fboundp 'jm_search_1) (cl-defgeneric jm_search_1 (this p1)))
(cl-defmethod jm_search_1 ((this Directory) l_file)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_search_2 this l_file nil)))))

    
    
    
    
    

(JR.classPackage "Directory" "org.allbinary.logic.io.file.directory")

