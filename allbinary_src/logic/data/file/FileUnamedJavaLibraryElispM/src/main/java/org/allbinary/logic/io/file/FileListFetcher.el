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
;;;; package org.allbinary.logic.io.file

(defclass FileListFetcher (JObject)
  ((f_subDirectory :initform nil)))

(defvar FileListFetcher.jcell_instance :jnone)
(defun FileListFetcher.jstatic_instance ()
  (when (eq FileListFetcher.jcell_instance :jnone) (setq FileListFetcher.jcell_instance nil) (setq FileListFetcher.jcell_instance (FileListFetcher.jnew_0)))
  FileListFetcher.jcell_instance)
(defun FileListFetcher.jset_instance (value) (setq FileListFetcher.jcell_instance value))
(gv-define-simple-setter FileListFetcher.jstatic_instance FileListFetcher.jset_instance)

(defun FileListFetcher.jnew_0 ()
  (let ((this (make-instance 'FileListFetcher)))
    (FileListFetcher.jinit_0 this)
    this))

(defun FileListFetcher.jinit_0 (this)
    (setf (slot-value this 'f_subDirectory) (SubDirectory.jm_getInstance_0))
  this)

    
(defun FileListFetcher.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileListFetcher.jstatic_instance)))))

    
(unless (fboundp 'jm_getFiles_1) (cl-defgeneric jm_getFiles_1 (this p1)))
(cl-defmethod jm_getFiles_1 ((this FileListFetcher) l_path)
  (let (l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_files (jm_search_1 (JR.lexicalField this 'f_subDirectory) (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil))))

    
(JR.defmethod jm_getFiles_2 ((this FileListFetcher) l_path l_includeExtensions)
  (JR.overload (list
    (list (lambda ( l_path l_includeExtensions) 
  (let (l_includeExtensionBasicArrayList l_size l_index l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (setf l_size (length l_includeExtensions))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_add_1 l_includeExtensionBasicArrayList (aref l_includeExtensions l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 l_includeExtensionBasicArrayList)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil)))) (list "S" "[L"))
    (list (lambda ( l_path l_includeExtension) 
  (let (l_includeExtensionBasicArrayList l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (jm_add_1 l_includeExtensionBasicArrayList l_includeExtension)
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 l_includeExtensionBasicArrayList)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil)))) (list "S" "S"))) l_path l_includeExtensions))

    
    
(unless (fboundp 'jm_getFiles_3) (cl-defgeneric jm_getFiles_3 (this p1 p2 p3)))
(cl-defmethod jm_getFiles_3 ((this FileListFetcher) l_path l_pathIncludes l_includeExtension)
  (let (l_includeExtensionBasicArrayList l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (jm_add_1 l_includeExtensionBasicArrayList l_includeExtension)
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2 l_includeExtensionBasicArrayList l_pathIncludes)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil))))

    
(JR.defmethod jm_getTrackedFiles_2 ((this FileListFetcher) l_path l_includeExtensions)
  (JR.overload (list
    (list (lambda ( l_path l_includeExtensions) 
  (let (l_includeExtensionBasicArrayList l_size l_index l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (setf l_size (length l_includeExtensions))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_add_1 l_includeExtensionBasicArrayList (aref l_includeExtensions l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 l_includeExtensionBasicArrayList)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil)))) (list "S" "[L"))
    (list (lambda ( l_path l_includeExtension) 
  (let (l_includeExtensionBasicArrayList l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_includeExtensionBasicArrayList (BasicArrayListD.jnew_0))
            (jm_add_1 l_includeExtensionBasicArrayList l_includeExtension)
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.jnew_1 l_includeExtensionBasicArrayList)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil)))) (list "S" "S"))) l_path l_includeExtensions))

    
    
(unless (fboundp 'jm_getDirectories_1) (cl-defgeneric jm_getDirectories_1 (this p1)))
(cl-defmethod jm_getDirectories_1 ((this FileListFetcher) l_path)
  (let (l_visitorFileFilter l_files)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_visitorFileFilter (VisitorFileFilter.jnew_1 (DirectoryBooleanFileVisitor.jnew_0)))
            (setf l_files (jm_search_2 (JR.lexicalField this 'f_subDirectory) l_visitorFileFilter (AbFile.jm_createAbFile_1 l_path)))
            (cl-return-from jreturn l_files)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_printStackTrace_0 l_e)
            (JR.println (JR.concat (JR.concat (JR.concat "Error: " (JR.str l_e)) (JR.unescape "\\nMsg: ")) (jm_getMessage_0 l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn nil))))


(JR.classPackage "FileListFetcher" "org.allbinary.logic.io.file")

